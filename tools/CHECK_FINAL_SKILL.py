#!/usr/bin/env python3
import re, pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skill_templates.xml"
txt = BASE.read_text(encoding='utf-8', errors='ignore')
ids = re.findall(r'<skill_template skill_id="(\d+)"', txt)
print(f"Total skill_templates: {len(ids)} unique {len(set(ids))}")
# Painter
pa = [x for x in ids if int(x) in [6794,6795,6859]]
print(f"Painter hero now present: {pa}")
# check 23043 etc
for q in [23043,23174,6406,478]:
    present = str(q) in ids
    print(f"{q} present: {present}")
