#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_armor_templates.xml"
txt = BASE.read_text(errors='ignore')
qs=set()
for m in re.finditer(r'quality="([^"]+)"', txt):
    qs.add(m.group(1))
print(qs)
