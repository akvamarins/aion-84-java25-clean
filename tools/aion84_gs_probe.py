#!/usr/bin/env python3
"""Headless 8.4 handshake probe for the local Aion GameServer.

This speaks only the GameServer handshake. It does not log into an account and
does not send a valid account/session key. Opcodes 0xCE and 0x158 are useful
diagnostic probes: 0xCE is captured from the 8.4 client; 0x158 is the legacy
7.5 login-auth packet and is sent only with zeroed session fields.
"""

from __future__ import annotations

import argparse
import socket
import struct
import time
from dataclasses import dataclass


STATIC_KEY = b"nKO/WctQ0AVLbpzfBkS6NevDYT8ourG5CRlmdjyJ72aswx4EPq1UgZhFMXH?3iI9"
SERVER_KEY_TAIL = bytes((0xA1, 0x6C, 0x54, 0x87))
SERVER_FALSE_KEY_XOR = 0xCD92E4D9
SERVER_FALSE_KEY_ADD = 0x3FF2CCDF
CLIENT_MARKER = 0x75
SERVER_NAMES = {
    0x0000: "SM_VERSION_CHECK",
    0x0126: "SM_AFTER_TIME_CHECK",
    0x016A: "SM_SERVER_SETTING",
    0x0027: "SM_TIME_CHECK",
    0x00C7: "SM_L2AUTH_LOGIN_CHECK",
}


def advance_key(key: int, amount: int) -> int:
    return (key + amount) & 0xFFFFFFFFFFFFFFFF


def derive_key(false_key: int) -> int:
    base_key = ((false_key - SERVER_FALSE_KEY_ADD) & 0xFFFFFFFF) ^ SERVER_FALSE_KEY_XOR
    return base_key | (int.from_bytes(SERVER_KEY_TAIL, "little") << 32)


def encrypt_body(plain: bytes, key: int) -> bytes:
    key_bytes = key.to_bytes(8, "little")
    out = bytearray(plain)
    out[0] ^= key_bytes[0]
    previous_cipher = out[0]
    for index in range(1, len(out)):
        out[index] ^= STATIC_KEY[index & 63] ^ key_bytes[index & 7] ^ previous_cipher
        previous_cipher = out[index]
    return bytes(out)


def decrypt_server_body(ciphertext: bytes, key: int) -> bytes:
    key_bytes = key.to_bytes(8, "little")
    out = bytearray(ciphertext)
    previous_cipher = out[0]
    out[0] ^= key_bytes[0]
    for index in range(1, len(out)):
        current_cipher = ciphertext[index]
        out[index] ^= STATIC_KEY[index & 63] ^ key_bytes[index & 7] ^ previous_cipher
        previous_cipher = current_cipher
    return bytes(out)


def client_packet(opcode: int, payload: bytes, key: int) -> bytes:
    packet_size = 5 + len(payload)
    encoded_opcode = (opcode + packet_size) & 0xFFFF
    checksum = (~encoded_opcode) & 0xFFFF
    plain = struct.pack("<H B H", encoded_opcode, CLIENT_MARKER, checksum) + payload
    encrypted = encrypt_body(plain, key)
    frame_size = len(encrypted) + 2
    return struct.pack("<H", frame_size) + encrypted


def decode_server_opcode(encoded: int) -> int:
    return (((encoded ^ 0xD9) - 0xD8) & 0xFFFF)


@dataclass
class FrameReader:
    sock: socket.socket
    buffer: bytearray

    @classmethod
    def for_socket(cls, sock: socket.socket) -> "FrameReader":
        return cls(sock=sock, buffer=bytearray())

    def read_frame(self, timeout: float) -> bytes | None:
        deadline = time.monotonic() + timeout
        while True:
            if len(self.buffer) >= 2:
                frame_size = struct.unpack_from("<H", self.buffer)[0]
                if frame_size < 2:
                    raise ValueError(f"invalid frame length {frame_size}")
                if len(self.buffer) >= frame_size:
                    frame = bytes(self.buffer[:frame_size])
                    del self.buffer[:frame_size]
                    return frame
            remaining = deadline - time.monotonic()
            if remaining <= 0:
                return None
            self.sock.settimeout(remaining)
            try:
                part = self.sock.recv(4096)
            except TimeoutError:
                return None
            if not part:
                return None
            self.buffer.extend(part)


def format_server_frame(frame: bytes, key: int) -> tuple[str, int]:
    plain = decrypt_server_body(frame[2:], key)
    if len(plain) >= 5:
        encoded = struct.unpack_from("<H", plain)[0]
        opcode = decode_server_opcode(encoded)
        payload = plain[5:]
        preview = payload[:48].hex(" ")
        if len(payload) > 48:
            preview += " ..."
        name = SERVER_NAMES.get(opcode, "unknown")
        return f"S2C {name} opcode=0x{opcode:04X} payload_bytes={len(payload)} payload={preview}", len(frame) - 2
    return f"S2C malformed bytes={len(plain)} data={plain.hex(' ')}", len(frame) - 2


def run_probe(host: str, port: int, opcode: int, payload: bytes, timeout: float) -> int:
    with socket.create_connection((host, port), timeout=timeout) as sock:
        reader = FrameReader.for_socket(sock)
        first = reader.read_frame(timeout)
        if first is None or len(first) != 11:
            raise RuntimeError(f"expected 11-byte SM_KEY, got {None if first is None else len(first)}")
        if first[4] != 0x56:
            raise RuntimeError(f"unexpected SM_KEY marker 0x{first[4]:02X}")

        false_key = int.from_bytes(first[7:11], "little")
        key0 = derive_key(false_key)
        print(f"connected {host}:{port}; SM_KEY false=0x{false_key:08X}; seed=0x{key0:016X}")

        # Exact 8426 x64 frame decoded from saved captures with this SM_KEY:
        # version=216, subversion=42, encoding=1252, Windows=6.2, tail=1.
        version_payload = struct.pack("<HHIIIB", 216, 42, 1252, 6, 2, 1)
        version_frame = client_packet(0x00C0, version_payload, key0)
        sock.sendall(version_frame)

        # The next client packet uses the key advanced by the 22-byte body.
        time_value = int(time.monotonic() * 1000) & 0xFFFFFFFF
        time_frame = client_packet(0x00DB, struct.pack("<I", time_value),
                                   advance_key(key0, len(version_frame) - 2))
        sock.sendall(time_frame)

        # Each direction advances by its encrypted packet-body length.
        candidate_key = advance_key(key0, (len(version_frame) - 2) + (len(time_frame) - 2))
        frames = []
        server_key = key0
        while True:
            frame = reader.read_frame(min(timeout, 0.8))
            if frame is None:
                break
            message, advance = format_server_frame(frame, server_key)
            print(message)
            frames.append(frame)
            server_key = advance_key(server_key, advance)

        sock.sendall(client_packet(opcode, payload, candidate_key))
        print(f"C2S probe opcode=0x{opcode:04X} payload={payload.hex(' ')}")

        response = reader.read_frame(timeout)
        if response is None:
            print("no immediate S2C response; inspect GameServer log for decoded/unknown opcode")
            return 0
        while response is not None:
            message, _ = format_server_frame(response, server_key)
            print(message)
            response = reader.read_frame(0.2)
    return 0


def parse_hex(value: str) -> bytes:
    cleaned = value.replace("0x", "").replace(",", " ")
    try:
        return bytes.fromhex(cleaned)
    except ValueError as exc:
        raise argparse.ArgumentTypeError(f"invalid hex bytes: {value}") from exc


def parse_opcodes(value: str) -> list[int]:
    try:
        opcodes = [int(part.strip(), 0) for part in value.split(",") if part.strip()]
    except ValueError as exc:
        raise argparse.ArgumentTypeError("opcodes must be comma-separated integers such as 0xCE,0x158") from exc
    if not opcodes:
        raise argparse.ArgumentTypeError("provide at least one opcode")
    return opcodes


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--host", default="127.0.0.1")
    parser.add_argument("--port", type=int, default=7777)
    parser.add_argument("--opcode", type=lambda value: int(value, 0), default=0x00CE)
    parser.add_argument("--payload", type=parse_hex, default=bytes.fromhex("00"))
    parser.add_argument("--opcodes", type=parse_opcodes, help="try each candidate on a fresh connection, e.g. 0xCE,0x158")
    parser.add_argument("--timeout", type=float, default=2.0)
    args = parser.parse_args()
    if args.opcodes:
        for candidate in args.opcodes:
            payload = bytes(24) if candidate == 0x0158 else (bytes.fromhex("00") if candidate == 0x00CE else args.payload)
            print(f"\n=== probe 0x{candidate:04X} ===")
            run_probe(args.host, args.port, candidate, payload, args.timeout)
        return 0
    return run_probe(args.host, args.port, args.opcode, args.payload, args.timeout)


if __name__ == "__main__":
    raise SystemExit(main())
