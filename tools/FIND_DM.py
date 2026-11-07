#!/usr/bin/env python3
import pathlib, re
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/dataholders/DataManager.java"
txt = p.read_text(errors='ignore')
# find ITEM_DATA
for m in re.finditer(r'ITEM_DATA.{0,200}', txt):
    print(m.group(0))
print("---")
# find item_templates
for m in re.finditer(r'item_templates.{0,200}', txt, re.IGNORECASE):
    print(m.group(0))
