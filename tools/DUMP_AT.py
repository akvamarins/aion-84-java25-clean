#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_armor_templates.xml"
txt = BASE.read_text(encoding='utf-8', errors='ignore')
# find sample with armor_type
m = re.search(r'<item_template id="110300881".*?armor_type="([^"]+)"', txt, re.DOTALL)
print(m.group(0)[:500] if m else "not found")
# list all armor_type
ats=set()
for mm in re.finditer(r'armor_type="([^"]+)"', txt):
    ats.add(mm.group(1))
print(ats)
# categories
cats=set()
for mm in re.finditer(r'category="([^"]+)"', txt):
    cats.add(mm.group(1))
print(cats)
