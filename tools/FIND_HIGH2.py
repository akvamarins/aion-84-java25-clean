#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
cnt=0
for f in sorted(BASE.glob("*.xml")):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)" level="(\d+)"', txt):
        lvl = int(m.group(2))
        if lvl>=80:
            nid = m.group(1)
            print(f"{nid} lvl {lvl} in {f.name}")
            cnt+=1
            if cnt>100:
                break
    if cnt>100:
        break
print(f"found {cnt}")
