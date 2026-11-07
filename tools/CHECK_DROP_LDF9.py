#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
files = list(BASE.glob("*.xml"))
print(f"Total drop files {len(files)}")
# check one
for f in files[:5]:
    print(f.name, f.stat().st_size)
    txt = f.read_text(errors='ignore')[:2000]
    print(txt[:500])
    print("---")
# check for 400080000 or LDF9 mobs
for f in files:
    txt = f.read_text(errors='ignore')
    if '400080000' in txt or 'Aphsaranta' in txt or 'LDF9' in txt:
        print(f"Found LDF9 in {f.name}")
