#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
# get all npc_templates with id 280k-295k
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)" level="(\d+)" name="([^"]*)".*?name_desc="([^"]*)"', txt, re.DOTALL):
        nid = int(m.group(1))
        lvl = int(m.group(2))
        name = m.group(3)
        desc = m.group(4)
        if 280000 <= nid <= 295000 and lvl>=75:
            print(f"{nid} lvl {lvl} name {name} desc {desc}")
