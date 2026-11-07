#!/usr/bin/env python3
import pathlib, re
pp = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/static_data.xml"
txt = pp.read_text(errors='ignore')
# find item_data
for m in re.finditer(r'<.*item.*\.xml.*>', txt, re.IGNORECASE):
    print(m.group(0))
