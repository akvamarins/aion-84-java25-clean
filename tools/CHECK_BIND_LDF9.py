#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/bind_points/bind_points.xml"
txt = BASE.read_text(errors='ignore')
# find LDF9
import re
for m in re.finditer(r'<bind_point name="([^"]*LDF9[^"]*)" npcid="(\d+)"', txt):
    print(m.group(0))
for m in re.finditer(r'<bind_point name="([^"]*Aphsar[^"]*)" npcid="(\d+)"', txt):
    print(m.group(0))
# count total
print(f"Total bind points: {txt.count('<bind_point')}")
# check last lines
print(txt[-2000:])
