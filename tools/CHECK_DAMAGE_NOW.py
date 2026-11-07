#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skills.xsd"
txt = p.read_text(encoding='utf-8')
print("damage in file:", "name=\"damage\"" in txt)
# Find line with damage
for i, line in enumerate(txt.splitlines(), 1):
    if "damage" in line.lower():
        print(f"{i}: {line.strip()}")
