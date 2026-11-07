#!/usr/bin/env python3
import pathlib
REAL = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
txt = REAL.read_text()
print(txt[:500])
# check contains
print("IDLDF8" in txt)
# split
for line in txt.splitlines()[:5]:
    print(line)
    if '|' in line:
        print(line.split('|'))
