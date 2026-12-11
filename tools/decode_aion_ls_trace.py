#!/usr/bin/env python3
"""Decrypt the opt-in raw LoginServer trace emitted by LoginConnection.

The trace format contains encrypted packet bytes, not credentials in cleartext.
The decoder recovers the per-connection Blowfish key from SM_INIT, reports
legacy checksum invariants, and prints packet summaries with session tokens
redacted. Requires the `cryptography` Python package.
"""

from __future__ import annotations

import argparse
import re
import sys
from dataclasses import dataclass, field
from pathlib import Path


STATIC_BLOWFISH_KEY = bytes.fromhex(
    "6b60cb5b82ce90b1cc2b6c556c6c6c6c"
)

TRACE_RE = re.compile(
    r"\[LOGIN-PCAP\] (?P<direction>C2S|S2C) conn=(?P<conn>-?\d+) "
    r"(?:raw|wire)=(?P<number>\d+)(?: name=(?P<name>\S+))? "
    r"peer=(?P<peer>\S+) bytes=(?P<size>\d+) "
    r"hex=(?P<hex>(?:[0-9A-Fa-f]{2}(?:\s+|$))+)"
)

C2S_NAMES = {
    0x02: "CM_PLAY",
    0x05: "CM_SERVER_LIST",
    0x07: "CM_AUTH_GG",
    0x0B: "CM_LOGIN",
}
S2C_NAMES = {
    0x00: "SM_INIT",
    0x01: "SM_LOGIN_FAIL",
    0x03: "SM_LOGIN_OK",
    0x04: "SM_SERVER_LIST",
    0x06: "SM_PLAY_FAIL",
    0x07: "SM_PLAY_OK",
    0x0B: "SM_AUTH_GG",
}


@dataclass
class PacketRecord:
    direction: str
    number: int
    name: str | None
    peer: str
    packet: bytes


@dataclass
class ConnectionTrace:
    records: list[PacketRecord] = field(default_factory=list)


def parse_trace(path: Path) -> dict[str, ConnectionTrace]:
    traces: dict[str, ConnectionTrace] = {}
    for line_number, line in enumerate(
        path.read_text(encoding="utf-8", errors="replace").splitlines(), start=1
    ):
        match = TRACE_RE.search(line)
        if not match:
            continue
        try:
            packet = bytes.fromhex(match.group("hex"))
        except ValueError as exc:
            raise ValueError(f"line {line_number}: invalid packet hex: {exc}") from exc
        expected_size = int(match.group("size"))
        if len(packet) != expected_size:
            raise ValueError(
                f"line {line_number}: logged size {expected_size}, parsed {len(packet)}"
            )
        conn_id = match.group("conn")
        traces.setdefault(conn_id, ConnectionTrace()).records.append(
            PacketRecord(
                direction=match.group("direction"),
                number=int(match.group("number")),
                name=match.group("name"),
                peer=match.group("peer"),
                packet=packet,
            )
        )
    return traces


def _swap_u32_words(data: bytes) -> bytes:
    if len(data) % 4:
        raise ValueError("Blowfish data must contain complete 32-bit words")
    return b"".join(data[i : i + 4][::-1] for i in range(0, len(data), 4))


def legacy_blowfish(data: bytes, key: bytes, *, decrypt: bool) -> bytes:
    """Run the repo's little-endian-word Blowfish variant using standard ECB."""
    if len(data) % 8:
        raise ValueError(f"Blowfish frame length {len(data)} is not a multiple of 8")
    try:
        from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
    except ImportError as exc:
        raise RuntimeError(
            "Install the Python package 'cryptography' to decode LoginServer traces"
        ) from exc

    normalized = _swap_u32_words(data)
    cipher = Cipher(algorithms.Blowfish(key), modes.ECB())
    context = cipher.decryptor() if decrypt else cipher.encryptor()
    transformed = context.update(normalized) + context.finalize()
    return _swap_u32_words(transformed)


def _u32le(data: bytes | bytearray, offset: int) -> int:
    return int.from_bytes(data[offset : offset + 4], "little")


def _put_u32le(data: bytearray, offset: int, value: int) -> None:
    data[offset : offset + 4] = (value & 0xFFFFFFFF).to_bytes(4, "little")


def undo_first_packet_xor(body: bytes) -> bytes:
    """Reverse CryptEngine.encXORPass used only on the initial SM_INIT."""
    data = bytearray(body)
    offset = 2  # AionServerPacket leaves the two-byte frame length outside crypto.
    stop = len(data) - 8
    pos = 4 + offset
    positions: list[int] = []
    while pos < stop:
        positions.append(pos - offset)
        pos += 4
    state_pos = pos - offset
    if state_pos + 4 > len(data) or not positions:
        raise ValueError("SM_INIT is too short for the initial XOR pass")

    state = _u32le(data, state_pos)
    for word_pos in reversed(positions):
        encoded = _u32le(data, word_pos)
        original = encoded ^ state
        previous_state = (state - original) & 0xFFFFFFFF
        _put_u32le(data, word_pos, original)
        state = previous_state
    return bytes(data)


def decrypt_sm_init(frame: bytes) -> tuple[bytes, bytes]:
    if len(frame) < 2 or int.from_bytes(frame[:2], "little") != len(frame):
        raise ValueError("SM_INIT outer frame length does not match captured bytes")
    encrypted_body = frame[2:]
    decrypted = legacy_blowfish(encrypted_body, STATIC_BLOWFISH_KEY, decrypt=True)
    plain = undo_first_packet_xor(decrypted)
    if not plain or plain[0] != 0x00:
        raise ValueError(
            "SM_INIT decode failed: opcode is not 0x00; check frame capture and byte order"
        )
    # body = opcode, sessionId, revision, scrambled RSA modulus, 16 unknown,
    # then the 16-byte Blowfish key sent to the client.
    key_offset = 1 + 4 + 4 + 128 + 16
    session_key = plain[key_offset : key_offset + 16]
    if len(session_key) != 16:
        raise ValueError("decoded SM_INIT does not contain a 16-byte session key")
    return plain, session_key


def checksum_report(plain: bytes) -> str:
    if len(plain) <= 4 or len(plain) % 4:
        return "checksum layout=invalid"
    prefix_xor = 0
    for offset in range(0, len(plain) - 4, 4):
        prefix_xor ^= _u32le(plain, offset)
    trailer = _u32le(plain, len(plain) - 4)
    flags = []
    if prefix_xor == 0:
        flags.append("prefix-zero")
    if prefix_xor == trailer:
        flags.append("trailer-matches-xor")
    if (prefix_xor ^ trailer) == 0:
        flags.append("whole-zero")
    if not flags:
        flags.append("no-known-checksum-rule")
    return (
        f"checksum={'+'.join(flags)} "
        f"prefixXor=0x{prefix_xor:08X} trailer=0x{trailer:08X}"
    )


def packet_summary(direction: str, plain: bytes) -> str:
    if len(plain) < 5:
        return f"malformed decrypted packet ({len(plain)} bytes)"
    opcode = plain[0]
    packet = plain[:-4]  # Strip the checksum; padding remains zero-filled.
    names = C2S_NAMES if direction == "C2S" else S2C_NAMES
    name = names.get(opcode, "unknown")

    if direction == "C2S" and opcode == 0x02 and len(packet) >= 10:
        server_id = packet[9]
        return f"{name} serverId={server_id} sessionFields=<redacted>"
    if direction == "S2C" and opcode in (0x01, 0x06) and len(packet) >= 5:
        response = int.from_bytes(packet[1:5], "little")
        return f"{name} responseId={response}"
    if direction == "S2C" and opcode == 0x07 and len(packet) >= 10:
        return f"{name} serverId={packet[9]} sessionFields=<redacted>"
    if direction == "S2C" and opcode == 0x03 and len(packet) >= 9:
        return f"{name} sessionFields=<redacted>"
    if direction == "S2C" and opcode == 0x04 and len(packet) >= 3:
        return summarize_server_list(packet)
    if direction == "C2S" and opcode == 0x0B:
        return f"{name} RSA credential block=<redacted> packetBytes={len(plain)}"
    if direction == "C2S" and opcode == 0x07:
        return f"{name} packetBytes={len(plain)}"
    return f"{name} opcode=0x{opcode:02X} packetBytes={len(plain)}"


def summarize_server_list(packet: bytes) -> str:
    count = packet[1]
    last_server = packet[2]
    offset = 3
    entries: list[str] = []
    entry_size = 21
    for _ in range(count):
        if offset + entry_size > len(packet):
            return f"SM_SERVER_LIST truncated entries={len(entries)}/{count}"
        server_id = packet[offset]
        ip = ".".join(str(value) for value in packet[offset + 1 : offset + 5])
        port = int.from_bytes(packet[offset + 5 : offset + 9], "little")
        online = bool(packet[offset + 15])
        entries.append(f"{server_id}@{ip}:{port} online={online}")
        offset += entry_size
    return f"SM_SERVER_LIST last={last_server} entries=[{', '.join(entries)}]"


def analyze_connection(conn_id: str, trace: ConnectionTrace) -> None:
    key: bytes | None = None
    print(f"connection {conn_id}:")
    for record in trace.records:
        if record.direction == "S2C" and record.name == "SM_INIT":
            try:
                plain, key = decrypt_sm_init(record.packet)
            except Exception as exc:
                print(f"  S2C #{record.number} SM_INIT: DECODE FAILED: {exc}")
                continue
            session_id = int.from_bytes(plain[1:5], "little")
            revision = int.from_bytes(plain[5:9], "little")
            print(
                f"  S2C #{record.number} SM_INIT: decoded; sessionId={session_id} "
                f"revision=0x{revision:08X}; session cipher key recovered (redacted)"
            )
            continue

        if key is None:
            print(
                f"  {record.direction} #{record.number} {record.name or ''}: "
                "waiting for a decodable SM_INIT"
            )
            continue

        if record.direction == "S2C":
            frame = record.packet
            if len(frame) < 2 or int.from_bytes(frame[:2], "little") != len(frame):
                print(f"  S2C #{record.number} {record.name}: bad outer frame length")
                continue
            encrypted_body = frame[2:]
        else:
            # Dispatcher removes the two-byte length prefix before processData.
            encrypted_body = record.packet

        try:
            plain = legacy_blowfish(encrypted_body, key, decrypt=True)
        except Exception as exc:
            print(f"  {record.direction} #{record.number}: DECODE FAILED: {exc}")
            continue

        print(
            f"  {record.direction} #{record.number}: "
            f"{checksum_report(plain)}; {packet_summary(record.direction, plain)}"
        )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("login_log", type=Path, help="LoginServer console.log with packet trace enabled")
    args = parser.parse_args()
    if not args.login_log.is_file():
        parser.error(f"log file not found: {args.login_log}")
    try:
        traces = parse_trace(args.login_log)
    except (OSError, ValueError) as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 2
    if not traces:
        print(
            "No [LOGIN-PCAP] records found. Start LoginServer with "
            "START_LOGIN_TRACE.bat, then reproduce one login.",
            file=sys.stderr,
        )
        return 1
    for conn_id, trace in traces.items():
        analyze_connection(conn_id, trace)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
