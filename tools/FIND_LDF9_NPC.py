#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)" level="(\d+)" name="([^"]*)" name_id="(\d+)" name_desc="([^"]*)"', txt):
        nid, lvl, name, name_id, name_desc = m.groups()
        lvl=int(lvl)
        if lvl>=81 and lvl<=86:
            # check if name_desc contains LDF9 or Aphsar
            if 'LDF9' in name_desc or 'Aphsar' in name_desc or 'aphsar' in name_desc.lower():
                print(f"{nid} lvl {lvl} desc {name_desc} file {f.name}")
