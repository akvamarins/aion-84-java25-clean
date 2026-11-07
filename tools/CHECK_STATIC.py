#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item_templates.xml"
if p.exists():
    print(p.stat().st_size)
    print(p.read_text(errors='ignore')[:2000])
else:
    print("not exists")
# check static_data.xml
pp = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/static_data.xml"
txt = pp.read_text(errors='ignore')
import re
for m in re.finditer(r'item_templates[^<]*', txt, re.IGNORECASE):
    print(m.group(0)[:500])
