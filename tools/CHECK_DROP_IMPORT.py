#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/static_data.xml"
txt = p.read_text(errors='ignore')
# find all imports
import re
for line in txt.splitlines():
    if "drop" in line.lower():
        print(line.strip())
