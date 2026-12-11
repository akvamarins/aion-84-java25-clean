#!/usr/bin/env python3
"""Find x64 RIP-relative references to the Game.dll handshake key state."""

from __future__ import annotations

import argparse
import re
from pathlib import Path

import capstone
import pefile


KEY_STATE_VAS = {
    0x181807848: "client key state A",
    0x181807850: "client key state B",
    0x181807859: "key initialized flag",
}
RIP_OPERAND = re.compile(r"\[rip\s*([+-])\s*(0x[0-9a-f]+)\]", re.IGNORECASE)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("game_dll", type=Path)
    args = parser.parse_args()

    image = pefile.PE(str(args.game_dll))
    if image.FILE_HEADER.Machine != 0x8664:
        raise SystemExit("This scanner expects the x64 Game.dll")

    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    md.skipdata = True
    hits: list[tuple[str, int, int, str, str]] = []

    for section in image.sections:
        if not (section.Characteristics & 0x20000000):
            continue
        start = section.PointerToRawData
        end = start + section.SizeOfRawData
        data = image.__data__[start:end]
        address = image.OPTIONAL_HEADER.ImageBase + section.VirtualAddress
        for ins_address, size, mnemonic, operands in md.disasm_lite(data, address):
            match = RIP_OPERAND.search(operands)
            if match is None:
                continue
            displacement = int(match.group(2), 16)
            if match.group(1) == "-":
                displacement = -displacement
            target = ins_address + size + displacement
            label = KEY_STATE_VAS.get(target)
            if label is not None:
                hits.append((section.Name.decode(errors="replace").strip("\0 "), ins_address, target, mnemonic, operands))

    for section, address, target, mnemonic, operands in hits:
        print(f"{section} VA=0x{address:X} -> {KEY_STATE_VAS[target]}: {mnemonic} {operands}")
    print(f"Found {len(hits)} key-state references")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
