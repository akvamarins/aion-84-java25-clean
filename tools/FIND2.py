#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game"
for f in BASE.rglob("ItemData*.java"):
    print(f)
    txt = f.read_text(errors='ignore')
    print(txt[:5000])

for f in BASE.rglob("*.xml"):
    if f.name=="items.xml" or f.name=="item_data.xml":
        print(f)
