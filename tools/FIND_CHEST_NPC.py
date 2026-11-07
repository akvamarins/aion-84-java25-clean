#!/usr/bin/env python3
import pathlib, re
BASE_NPC = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates.xml"
txt = BASE_NPC.read_text(errors='ignore')
# find 217100
m = re.search(r'<npc_template npc_id="217100".{0,1000}', txt, re.DOTALL)
if m:
    print(m.group(0)[:2000])
else:
    print("not found in npc_templates.xml")
# check other files
for f in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/*.xml"):
    t = f.read_text(errors='ignore')
    if '217100' in t:
        print(f"Found in {f.name}")
        idx = t.find('217100')
        print(t[idx-200:idx+1000])
        break
