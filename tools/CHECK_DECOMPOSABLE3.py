#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/decomposable_items/decomposable_selectitems.xml"
txt = BASE.read_text(errors='ignore')
lines = txt.splitlines()
line = lines[59536]
print(repr(line))
for i,c in enumerate(line):
    print(i, c, ord(c))
