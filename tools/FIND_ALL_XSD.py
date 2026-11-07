#!/usr/bin/env python3
import pathlib, glob
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for f in base.rglob("skills.xsd"):
    print(f)
    txt = f.read_text(errors='ignore')
    has = 'name="damage"' in txt
    print("  has damage:", has)
