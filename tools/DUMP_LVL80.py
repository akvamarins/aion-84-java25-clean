#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates.xml"
txt = BASE.read_text(errors='ignore')
# find a lvl 80 mob with rank ELITE or similar
for m in re.finditer(r'<npc_template npc_id="(\d+)" level="80".*?>(.*?)</npc_template>', txt, re.DOTALL):
    nid = m.group(1)
    block = m.group(0)
    if 'ELITE' in block and 'NORMAL' in block:
        print(block[:1500])
        print("---")
        break
