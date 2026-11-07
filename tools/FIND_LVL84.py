#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)" level="(\d+)"', txt):
        nid = int(m.group(1))
        lvl = int(m.group(2))
        if lvl in (84,85):
            print(f"{nid} lvl {lvl} file {f.name}")
