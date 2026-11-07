#!/usr/bin/env python3
import pathlib
REAL = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
for line in REAL.read_text().splitlines():
    if 'IDLDF8_Lab' in line and 'Boss' in line:
        print(line)
    if 'IDF8_House' in line and 'Boss' in line:
        print(line)
