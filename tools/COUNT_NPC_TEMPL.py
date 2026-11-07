#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/*.xml"):
    txt = p.read_text(errors='ignore')
    if '650025' in txt:
        print(f"Found 650025 in {p.name}")
        break
else:
    print("Not found in any npc_templates")

# check count of npc templates total
import re
total=0
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/*.xml"):
    txt = p.read_text(errors='ignore')
    cnt = txt.count('<npc_template')
    total+=cnt
print(f"Total npc templates across files {total}")
