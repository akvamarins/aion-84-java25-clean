#!/usr/bin/env python3
"""Find string references and opcode immediates in an x64 Aion Game.dll."""

from __future__ import annotations

import argparse
import re
from pathlib import Path

import capstone
import pefile


RIP_REF = re.compile(r"\[rip\s*([+-])\s*(0x[0-9a-f]+)\]", re.IGNORECASE)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("game_dll", type=Path)
    parser.add_argument("terms", nargs="+", help="ASCII/UTF-16LE string fragments")
    parser.add_argument("--show-functions", action="store_true", help="disassemble enclosing x64 functions for string xrefs")
    parser.add_argument("--immediates", nargs="*", type=lambda value: int(value, 0), default=[], help="also locate instructions whose final operand is one of these integer literals")
    parser.add_argument("--call-targets", nargs="*", type=lambda value: int(value, 0), default=[], help="locate direct CALL references to these VAs")
    parser.add_argument("--function-at", nargs="*", type=lambda value: int(value, 0), default=[], help="disassemble the enclosing x64 function for each VA")
    parser.add_argument("--context-instructions", type=int, default=14, help="instructions shown on each side of a reference")
    parser.add_argument("--disasm-range", nargs=2, type=lambda value: int(value, 0), metavar=("VA", "SIZE"), help="disassemble an exact VA range, including code without .pdata")
    args = parser.parse_args()

    image = pefile.PE(str(args.game_dll))
    if image.FILE_HEADER.Machine != 0x8664:
        raise SystemExit("This scanner expects an x64 PE")
    base = image.OPTIONAL_HEADER.ImageBase
    terms = [term.lower() for term in args.terms]
    strings: list[tuple[int, str, str]] = []

    for section in image.sections:
        raw = section.get_data()
        start = section.PointerToRawData
        for encoding, data in (("ascii", raw), ("utf16le", raw)):
            searchable = data.lower()
            for term in terms:
                needle = term.encode("ascii") if encoding == "ascii" else term.encode("utf-16le")
                offset = 0
                while True:
                    found = searchable.find(needle, offset)
                    if found < 0:
                        break
                    file_offset = start + found
                    try:
                        rva = image.get_rva_from_offset(file_offset)
                    except Exception:
                        offset = found + 1
                        continue
                    strings.append((base + rva, term, encoding))
                    offset = found + 1

    strings = sorted(set(strings))
    print("STRING MATCHES")
    for address, term, encoding in strings:
        print(f"0x{address:X} {encoding} {term}")

    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    md.skipdata = True
    if args.disasm_range:
        address, size = args.disasm_range
        code = image.get_data(address - base, size)
        print(f"\nRANGE 0x{address:X}-0x{address + len(code):X}")
        for ins in md.disasm(code, address):
            print(f"0x{ins.address:X}: {ins.mnemonic} {ins.op_str}")
        return 0
    xrefs: list[tuple[int, int, str]] = []
    code_refs: list[tuple[int, str]] = []
    targets = {address: term for address, term, _ in strings}
    immediate_hits = 0
    call_hits = 0
    for section in image.sections:
        if not (section.Characteristics & 0x20000000):
            continue
        raw = section.get_data()
        va = base + section.VirtualAddress
        for address, size, mnemonic, operands in md.disasm_lite(raw, va):
            last_operand = operands.rsplit(",", 1)[-1].strip()
            try:
                literal = int(last_operand, 0)
            except ValueError:
                literal = None
            if literal in args.immediates:
                print(f"IMMEDIATE 0x{address:X}: {mnemonic} {operands}")
                immediate_hits += 1
                code_refs.append((address, f"immediate 0x{literal:X}"))
            if mnemonic == "call" and literal in args.call_targets:
                print(f"CALLREF 0x{address:X} -> 0x{literal:X}")
                call_hits += 1
                code_refs.append((address, f"call target 0x{literal:X}"))
            match = RIP_REF.search(operands)
            if not match:
                continue
            displacement = int(match.group(2), 16) * (1 if match.group(1) == "+" else -1)
            target = address + size + displacement
            if target in targets:
                xrefs.append((address, target, targets[target]))
                code_refs.append((address, f"string {targets[target]}"))
                print(f"XREF 0x{address:X} -> 0x{target:X} ({targets[target]}): {mnemonic} {operands}")

    if (args.show_functions and code_refs) or args.function_at:
        entries = getattr(image, "DIRECTORY_ENTRY_EXCEPTION", [])
        ranges: dict[tuple[int, int], list[tuple[int, str]]] = {}
        for address, label in (code_refs if args.show_functions else []):
            rva = address - base
            runtime = next((entry.struct for entry in entries
                            if entry.struct.BeginAddress <= rva < entry.struct.EndAddress), None)
            if runtime is None:
                print(f"No .pdata function range for xref 0x{address:X} ({label})")
                continue
            begin, end = runtime.BeginAddress, runtime.EndAddress
            ranges.setdefault((begin, end), []).append((address, label))

        for address in args.function_at:
            rva = address - base
            runtime = next((entry.struct for entry in entries
                            if entry.struct.BeginAddress <= rva < entry.struct.EndAddress), None)
            if runtime is None:
                print(f"No .pdata function range for requested VA 0x{address:X}")
                continue
            key = (runtime.BeginAddress, runtime.EndAddress)
            ranges.setdefault(key, []).append((address, "requested function address"))

        for (begin, end), references in ranges.items():
            code = image.get_data(begin, end - begin)
            function_va = base + begin
            instructions = list(md.disasm(code, function_va))
            print(f"\nFUNCTION 0x{function_va:X}-0x{base + end:X}")
            for address, label in references:
                index = next((i for i, ins in enumerate(instructions) if ins.address == address), None)
                if index is None:
                    continue
                print(f"  context for {label} xref 0x{address:X}:")
                context = args.context_instructions
                for ins in instructions[max(0, index - context):index + context + 1]:
                    marker = ">" if ins.address == address else " "
                    print(f"{marker} 0x{ins.address:X}: {ins.mnemonic} {ins.op_str}")

    print(f"\nFound {len(strings)} string occurrences, {len(xrefs)} direct string references, {immediate_hits} immediate hits, and {call_hits} direct call references")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
