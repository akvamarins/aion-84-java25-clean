#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_armor_templates.xml"
txt = BASE.read_text(encoding='utf-8', errors='ignore')
# find different categories
cats = {}
for m in re.finditer(r'<item_template id="(\d+)"[^>]*category="([^"]+)"[^>]*slot="(\d+)"[^>]*>', txt):
    cat = m.group(2)
    slot = m.group(3)
    if cat not in cats:
        cats[cat]=slot
print(cats)
# also armor_type
ats={}
for m in re.finditer(r'<item_template id="(\d+)"[^>]*armor_type="([^"]+)"[^>]*category="([^"]+)"', txt):
    at = m.group(2)
    cat = m.group(3)
    ats[cat]=at
print(ats)
