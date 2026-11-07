#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
# check for 859215
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if '859215' in txt:
        print(f"Found 859215 in {f.name}")
        m = re.search(r'<npc_template npc_id="859215".{0,500}', txt, re.DOTALL)
        if m:
            print(m.group(0)[:1000])
        break
else:
    print("859215 not found")
# check 663446
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if '663446' in txt:
        print(f"Found 663446 in {f.name}")
        break
else:
    print("663446 not found")
