#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="2([4-8]\d{4})" level="80"', txt):
        nid = m.group(1)
        # get full line
        start = max(0, m.start()-100)
        print(txt[start:m.start()+500][:600])
        print("---")
        break
