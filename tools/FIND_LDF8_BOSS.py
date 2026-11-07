#!/usr/bin/env python3
import pathlib
REAL = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
for line in REAL.read_text().splitlines():
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    if 'IDLDF8' in name or 'IDF8' in name or 'LDF8' in name:
        if 'Boss' in name:
            print(line)
