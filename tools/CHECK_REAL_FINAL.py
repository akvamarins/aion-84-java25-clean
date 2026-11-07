#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
for line in BASE.read_text().splitlines():
    if '650025' in line:
        print(line)
    if 'Final' in line:
        print(line)
