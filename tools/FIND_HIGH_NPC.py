#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
total=0
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    total+= txt.count('<npc_template')
print(f"Total npc_templates {total}")
# find high level 81+
cnt=0
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template id="(\d+)"[^>]*level="(\d+)"', txt):
        lvl = int(m.group(2))
        if lvl>=81:
            nid = int(m.group(1))
            print(f"{nid} lvl {lvl} in {f.name}")
            cnt+=1
            if cnt>30:
                break
    if cnt>30:
        break
