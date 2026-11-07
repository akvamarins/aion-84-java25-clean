#!/usr/bin/env python3
import pathlib, re
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates_84*.xml"):
    txt = p.read_text(errors='ignore')
    if '650025' in txt:
        idx = txt.find('650025')
        print(f"Found in {p.name}")
        print(txt[idx-200:idx+1000])
