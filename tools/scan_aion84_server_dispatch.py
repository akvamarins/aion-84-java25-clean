#!/usr/bin/env python3
"""Extract Aion 8.4/8.6 server-to-client opcodes from the installed x64 Game.dll.

The current 8426.0903.1029.24009 build dispatches 16-bit incoming opcodes
through a table of 32-bit RVAs at RVA 0x891A04. The dispatch guard accepts
0x0000..0x01C1. This utility reports opcode-to-handler RVAs and can disassemble
selected handler branches. It does not assign packet names; names require
matching each branch's parser layout to a packet serializer or a captured body.
"""

from __future__ import annotations

import argparse
import csv
import struct
import sys
from pathlib import Path

import capstone
import pefile


TABLE_RVA = 0x891A04
MAX_OPCODE = 0x01C1
EXPECTED_VERSION = "8426.0903.1029.24009"
COMMON_RETURN_RVA = 0x8919D7


def parse_opcode(value: str) -> int:
    return int(value, 0)


def get_handler_rva(image: pefile.PE, opcode: int) -> int:
    if not 0 <= opcode <= MAX_OPCODE:
        raise ValueError(f"opcode {opcode:#06x} is outside the client's dispatch guard 0..{MAX_OPCODE:#06x}")
    entry = image.get_data(TABLE_RVA + opcode * 4, 4)
    if len(entry) != 4:
        raise ValueError(f"could not read table entry for {opcode:#06x}")
    return struct.unpack("<I", entry)[0]


def get_file_versions(image: pefile.PE) -> set[str]:
    versions: set[str] = set()
    for file_info in image.FileInfo or []:
        for info in file_info:
            for string_table in getattr(info, "StringTable", []):
                entries = getattr(string_table, "entries", {})
                for key in (b"FileVersion", b"ProductVersion"):
                    value = entries.get(key)
                    if value:
                        versions.add(value.decode("utf-8", errors="replace"))
    return versions


def disassemble_branch(image: pefile.PE, opcode: int, handler_rva: int, limit: int) -> list[str]:
    base = image.OPTIONAL_HEADER.ImageBase
    code = image.get_data(handler_rva, 0x300)
    decoder = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    lines: list[str] = []
    for index, instruction in enumerate(decoder.disasm(code, base + handler_rva)):
        lines.append(f"  {instruction.address - base:08X}: {instruction.mnemonic:<8} {instruction.op_str}")
        if index + 1 >= limit:
            break
        if instruction.mnemonic == "jmp" and instruction.op_str.lower() == hex(base + COMMON_RETURN_RVA):
            break
    return lines


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("game_dll", type=Path)
    parser.add_argument("--opcode", type=parse_opcode, action="append", default=[], help="show a selected opcode branch; repeatable")
    parser.add_argument("--csv", type=Path, help="write the full opcode-to-handler map to this CSV path")
    parser.add_argument("--limit", type=int, default=60, help="maximum instructions per selected branch")
    args = parser.parse_args()

    image = pefile.PE(str(args.game_dll))
    if image.FILE_HEADER.Machine != 0x8664:
        raise SystemExit("expected an x64 Game.dll")
    versions = get_file_versions(image)
    if EXPECTED_VERSION not in versions:
        found = ", ".join(sorted(versions)) if versions else "no PE version resource"
        raise SystemExit(f"expected Game.dll {EXPECTED_VERSION}; found {found}")
    print(f"Game.dll: {args.game_dll}")
    print(f"Dispatch table RVA: {TABLE_RVA:#08x}; max opcode: {MAX_OPCODE:#06x}")
    print(f"Verified PE file/product version: {EXPECTED_VERSION}")

    rows = [(opcode, get_handler_rva(image, opcode)) for opcode in range(MAX_OPCODE + 1)]
    aliases: dict[int, list[int]] = {}
    for opcode, handler_rva in rows:
        aliases.setdefault(handler_rva, []).append(opcode)
    print(f"Entries: {len(rows)}; distinct handler branches: {len(aliases)}")

    if args.csv:
        args.csv.parent.mkdir(parents=True, exist_ok=True)
        with args.csv.open("w", newline="", encoding="utf-8") as output:
            writer = csv.writer(output)
            writer.writerow(("opcode", "handler_rva", "handler_va", "aliases"))
            for opcode, handler_rva in rows:
                alias_text = " ".join(f"0x{x:04X}" for x in aliases[handler_rva])
                writer.writerow((f"0x{opcode:04X}", f"0x{handler_rva:08X}", f"0x{image.OPTIONAL_HEADER.ImageBase + handler_rva:X}", alias_text))
        print(f"CSV: {args.csv}")

    if args.opcode:
        for opcode in args.opcode:
            handler_rva = get_handler_rva(image, opcode)
            alias_text = ", ".join(f"0x{x:04X}" for x in aliases[handler_rva])
            print(f"\nOpcode 0x{opcode:04X}: handler RVA 0x{handler_rva:08X}; same-handler aliases: {alias_text}")
            for line in disassemble_branch(image, opcode, handler_rva, args.limit):
                print(line)
    else:
        print("\nOpcode-to-handler RVAs:")
        for opcode, handler_rva in rows:
            print(f"0x{opcode:04X},0x{handler_rva:08X}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
