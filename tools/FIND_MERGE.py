#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for p in BASE.rglob("*.java"):
    txt = p.read_text(errors='ignore')
    if 'item_armor_templates.xml' in txt:
        print(p)
