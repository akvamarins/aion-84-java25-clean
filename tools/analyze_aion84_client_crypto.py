#!/usr/bin/env python3
"""Decode saved Aion 8.4 handshake logs using the x64 Game.dll cipher.

The analyzer never searches or adjusts the negotiated key. It starts each
direction from that session's SM_KEY value, decrypts frames with ciphertext
feedback, and reports header validation separately from decryption.
"""

from __future__ import annotations

import argparse
import re
import struct
from dataclasses import dataclass, field
from pathlib import Path


STATIC_KEY = b"nKO/WctQ0AVLbpzfBkS6NevDYT8ourG5CRlmdjyJ72aswx4EPq1UgZhFMXH?3iI9"
FALSE_KEY_XOR = 0xCD92E4D9
FALSE_KEY_ADD = 0x3FF2CCDF
KEY_HIGH_DWORD = 0x87546CA1
CLIENT_MARKER = 0x75
SERVER_MARKER = 0x56
MASK64 = (1 << 64) - 1

HEX = r"(?P<hex>(?:[0-9A-Fa-f]{2}[ \t]*)+)"
SM_KEY_RE = re.compile(r"GS->CM SM_KEY to (?P<ip>\S+) \((?P<size>\d+) bytes\):[ \t]*" + HEX)
CM_RAW_RE = re.compile(
    r"CM->GS raw #(?P<number>\d+) from (?P<ip>\S+) state=\S+ "
    r"\((?P<size>\d+) bytes\):[ \t]*" + HEX
)
GS_WIRE_RE = re.compile(
    r"GS->CM (?P<name>[A-Z0-9_]+) wire packet #(?P<number>\d+) to (?P<ip>\S+) "
    r"\((?P<size>\d+) bytes\):[ \t]*" + HEX
)


@dataclass
class Session:
    ip: str
    sm_key: bytes
    client_frames: list[tuple[int, bytes]] = field(default_factory=list)
    server_frames: list[tuple[str, int, bytes]] = field(default_factory=list)


def parse_hex(match: re.Match[str]) -> bytes:
    data = bytes.fromhex(match.group("hex"))
    expected = int(match.group("size"))
    if len(data) != expected:
        raise ValueError(f"logged length says {expected}, parsed {len(data)} bytes")
    return data


def parse_sessions(path: Path) -> list[Session]:
    sessions: list[Session] = []
    active: Session | None = None
    for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
        match = SM_KEY_RE.search(line)
        if match:
            active = Session(match.group("ip"), parse_hex(match))
            sessions.append(active)
            continue

        if active is None:
            continue

        match = CM_RAW_RE.search(line)
        if match and match.group("ip") == active.ip:
            active.client_frames.append((int(match.group("number")), parse_hex(match)))
            continue

        match = GS_WIRE_RE.search(line)
        if match and match.group("ip") == active.ip:
            active.server_frames.append(
                (match.group("name"), int(match.group("number")), parse_hex(match))
            )
    return [session for session in sessions if session.client_frames or session.server_frames]


def base_key_from_sm_key(packet: bytes) -> int:
    # SM_KEY's unencrypted wire body starts after the two-byte frame length;
    # opcode(2), marker(1), and checksum(2) precede the 32-bit false key.
    if len(packet) < 11:
        raise ValueError(f"SM_KEY is too short ({len(packet)} bytes)")
    false_key = int.from_bytes(packet[7:11], "little")
    return (((false_key - FALSE_KEY_ADD) & 0xFFFFFFFF) ^ FALSE_KEY_XOR) & 0xFFFFFFFF


def initial_stream_key(base_key: int) -> int:
    return ((KEY_HIGH_DWORD << 32) | base_key) & MASK64


def decrypt_body(ciphertext: bytes, key: int) -> bytes:
    if not ciphertext:
        return b""
    key_bytes = key.to_bytes(8, "little")
    plain = bytearray(ciphertext)
    plain[0] ^= key_bytes[0]
    previous_ciphertext = ciphertext[0]
    for i in range(1, len(ciphertext)):
        plain[i] = ciphertext[i] ^ STATIC_KEY[i & 63] ^ key_bytes[i & 7] ^ previous_ciphertext
        previous_ciphertext = ciphertext[i]
    return bytes(plain)


def client_header(plain: bytes) -> tuple[bool, int | None]:
    if len(plain) < 5 or plain[2] != CLIENT_MARKER:
        return False, None
    encoded_opcode = int.from_bytes(plain[:2], "little")
    checksum = int.from_bytes(plain[3:5], "little")
    if checksum != ((~encoded_opcode) & 0xFFFF):
        return False, None
    return True, (encoded_opcode - len(plain)) & 0xFFFF


def server_header(plain: bytes) -> tuple[bool, int | None]:
    if len(plain) < 5 or plain[2] != SERVER_MARKER:
        return False, None
    encoded_opcode = int.from_bytes(plain[:2], "little")
    checksum = int.from_bytes(plain[3:5], "little")
    if checksum != ((~encoded_opcode) & 0xFFFF):
        return False, None
    return True, (((encoded_opcode ^ 0xD9) - 0xD8) & 0xFFFF)


def analyze_session(index: int, session: Session) -> None:
    base_key = base_key_from_sm_key(session.sm_key)
    seed = initial_stream_key(base_key)
    false_key = int.from_bytes(session.sm_key[7:11], "little")
    print(f"session {index}: peer={session.ip} falseKey=0x{false_key:08X} "
          f"baseKey=0x{base_key:08X} initial=0x{seed:016X}")

    key = seed
    expected_number = 1
    for number, ciphertext in session.client_frames:
        if number != expected_number:
            print(f"  C2S raw #{number}: gap (expected #{expected_number}); key state unknown, stopping direction")
            break
        plain = decrypt_body(ciphertext, key)
        valid, opcode = client_header(plain)
        status = f"valid header opcode=0x{opcode:04X}" if valid else "header FAIL"
        print(f"  C2S raw #{number} len={len(ciphertext)}: {status}; plaintext={plain[:16].hex(' ').upper()}")
        if valid and opcode == 0x00C0 and len(plain) >= 22:
            version, subversion, encoding, windows_version, windows_subversion = struct.unpack_from(
                "<HHIII", plain, 5
            )
            print(
                "    version fields: "
                f"version={version} subversion={subversion} encoding={encoding} "
                f"windowsVersion={windows_version} windowsSubVersion={windows_subversion} "
                f"tail=0x{plain[21]:02X}"
            )
        key = (key + len(ciphertext)) & MASK64
        expected_number += 1

    key = seed
    expected_number = 1
    for name, number, wire in session.server_frames:
        if number != expected_number:
            print(f"  S2C wire #{number} {name}: gap (expected #{expected_number}); key state unknown, stopping direction")
            break
        expected_number += 1
        if name == "SM_KEY":
            continue
        if len(wire) < 2:
            print(f"  S2C wire #{number} {name}: truncated outer length")
            break
        body = wire[2:]
        plain = decrypt_body(body, key)
        valid, opcode = server_header(plain)
        status = f"valid header opcode=0x{opcode:04X}" if valid else "header FAIL"
        print(f"  S2C wire #{number} {name} len={len(body)}: {status}; plaintext={plain[:16].hex(' ').upper()}")
        key = (key + len(body)) & MASK64


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("log", type=Path, help="GameServer console.log containing HANDSHAKE-PCAP lines")
    args = parser.parse_args()

    sessions = parse_sessions(args.log)
    if not sessions:
        raise SystemExit("no handshake sessions with SM_KEY and packet captures found")
    for index, session in enumerate(sessions, start=1):
        analyze_session(index, session)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
