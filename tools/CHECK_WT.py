#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_armor_templates.xml"
# Actually weapons may be in different file? Check item_weapon_templates?
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item"
for f in p.glob("*.xml"):
    txt = f.read_text(errors='ignore')[:5000]
    if 'weapon_type' in txt.lower():
        print(f.name, "has weapon")
# Also check all item templates folder
for f in p.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if 'weapon_type' in txt:
        m = re.search(r'weapon_type="([^"]+)"', txt)
        if m:
            print(f.name, m.group(1))
