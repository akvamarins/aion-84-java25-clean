#!/usr/bin/env python3
import pathlib, re
BASE_NPC = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
existing=set()
for f in BASE_NPC.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)"', txt):
        existing.add(int(m.group(1)))

REAL_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
real_ids=[]
for line in REAL_FILE.read_text().splitlines():
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    real_ids.append((int(nid), name))

missing=[]
for nid,name in real_ids:
    if nid not in existing:
        missing.append((nid,name))

print(f"Existing total {len(existing)}")
print(f"Real 8.4 mobs {len(real_ids)}")
print(f"Missing {len(missing)}")

out = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/MISSING_84.txt"
out.write_text("\n".join(f"{nid}|{name}" for nid,name in sorted(missing)), encoding='utf-8')

for nid,name in sorted(missing)[:50]:
    print(nid,name)
