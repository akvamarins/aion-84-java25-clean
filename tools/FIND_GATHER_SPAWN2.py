#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns"
for f in BASE.glob("*.xml"):
    txt = f.read_text(encoding='utf-8', errors='ignore')[:2000]
    if 'gather' in txt.lower() or '400001' in txt:
        print(f.name)
        break
# check content
for f in list(BASE.glob("*.xml"))[:5]:
    txt = f.read_text(encoding='utf-8', errors='ignore')
    if '<gatherable' in txt.lower():
        print(f"Found gatherable tag in {f.name}")
