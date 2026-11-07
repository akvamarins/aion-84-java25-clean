#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/static_data.xml"
txt = p.read_text(errors='ignore')
import re
for m in re.finditer(r'<import file="([^"]*npc_drops[^"]*)"', txt):
    print(m.group(1))
# also check if folder imported twice
print("--- all imports ---")
for m in re.finditer(r'<import file="([^"]+)"', txt):
    if "drop" in m.group(1).lower():
        print(m.group(1))
