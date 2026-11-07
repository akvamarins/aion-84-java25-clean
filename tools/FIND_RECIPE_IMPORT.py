#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/static_data.xml"
txt = BASE.read_text(errors='ignore')
# find recipe import
import re
for m in re.finditer(r'<recipe.*?</recipe>', txt, re.DOTALL):
    print(m.group(0)[:1000])
print(txt[txt.find('recipe'):txt.find('recipe')+2000])
