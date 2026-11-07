#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/static_data.xml"
txt = BASE.read_text(errors='ignore')
import re
for m in re.finditer(r'<import file="npc_skills[^"]*"[^>]*>', txt):
    print(m.group(0))
for m in re.finditer(r'npc_skill[^<]*', txt, re.IGNORECASE):
    print(m.group(0)[:500])
