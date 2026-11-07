#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates_84_MISSING_2066.xml"
txt = BASE.read_text(errors='ignore')
m = re.search(r'<npc_template npc_id="650025".{0,500}', txt, re.DOTALL)
if m:
    print(m.group(0)[:1000])
