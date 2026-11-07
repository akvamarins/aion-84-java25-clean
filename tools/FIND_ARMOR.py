#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src"
for f in BASE.rglob("*.java"):
    txt = f.read_text(errors='ignore')
    if 'item_armor_templates' in txt:
        print(f)
        for m in re.finditer(r'.{0,80}item_armor_templates.{0,80}', txt):
            print(m.group(0))
            break
