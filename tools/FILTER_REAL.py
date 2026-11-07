#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/LDF9_IDS.txt"
lines = BASE.read_text().splitlines()
# filter to real mobs: name contains _85_ or _80_ and not FOBJ, not Test_Basic_Cart, not Door, not Condition, not Area, not Tower
real_mobs=[]
for line in lines:
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    nid=int(nid)
    # exclude non-monster patterns
    if any(x in name for x in ['FOBJ','Condition','Area','Tower','Door','Cart','Sensor','ItemUse','Boomup','CutScene','Homing','Check','Ctrl']):
        continue
    if '_85_' in name or '_80_' in name or 'BOSS' in name:
        # further filter to exclude test basic that are not monsters? Keep test basic but they are mobs
        real_mobs.append((nid,name))

print(f"Real mobs filtered: {len(real_mobs)}")
for nid,name in sorted(real_mobs)[:100]:
    print(nid,name)

# save filtered
out = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/LDF9_REAL_MOBS.txt"
out.write_text("\n".join(f"{nid}|{name}" for nid,name in sorted(real_mobs)), encoding='utf-8')
