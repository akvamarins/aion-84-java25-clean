#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
all_npcs={}
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)" level="(\d+)" name="([^"]*)" name_id="\d+" name_desc="([^"]*)"', txt):
        nid=int(m.group(1))
        lvl=int(m.group(2))
        if lvl>=81:
            all_npcs[nid]=(lvl, m.group(3), m.group(4))
for nid in sorted(all_npcs):
    lvl,name,desc = all_npcs[nid]
    print(f"{nid} lvl {lvl} {desc}")
