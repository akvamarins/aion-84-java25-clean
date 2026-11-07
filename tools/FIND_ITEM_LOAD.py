#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game"
# find item loading code
for f in BASE.rglob("*.java"):
    txt = f.read_text(errors='ignore')
    if 'item_armor_templates' in txt.lower() or 'item_templates' in txt.lower():
        if 'item_armor' in txt.lower() and 'load' in txt.lower():
            print(f.name)
            # print snippet
            import re
            m = re.search(r'.{0,100}item_armor.{0,100}', txt, re.IGNORECASE)
            if m:
                print(m.group(0)[:500])
                print("---")
    if len(list(BASE.rglob("*.java")))>10000:
        break
