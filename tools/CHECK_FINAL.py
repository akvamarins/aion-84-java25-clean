#!/usr/bin/env python3
import pathlib, re
BASE_NPC = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
existing=set()
for f in BASE_NPC.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)"', txt):
        existing.add(int(m.group(1)))
REAL_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
real=[]
for line in REAL_FILE.read_text().splitlines():
    if '|' not in line:
        continue
    nid,_ = line.split('|',1)
    real.append(int(nid))
missing = [nid for nid in real if nid not in existing]
print(f"Existing {len(existing)}, Real {len(real)}, Missing now {len(missing)}")
