#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/config"
for p in BASE.rglob("*.properties"):
    txt = p.read_text(errors='ignore')
    if 'kinah' in txt.lower() or 'drop' in txt.lower():
        print(f"== {p.name} ==")
        for line in txt.splitlines():
            if 'kinah' in line.lower() or 'drop' in line.lower():
                print(line)
        print()
