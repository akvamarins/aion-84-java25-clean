#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for p in BASE.glob("**/*.sh"):
    txt = p.read_text(errors='ignore')
    if 'item_armor' in txt.lower():
        print(p)
        print(txt[:1000])
        print("---")
