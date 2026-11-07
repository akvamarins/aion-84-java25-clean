#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/bind_points"
# find files
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    # check for 400080000
    if '400080000' in txt or 'Aphsaranta' in txt:
        print(f.name, "has Aphsaranta")
    # count
    c = len(re.findall(r'<bind_point', txt))
    print(f.name, c)
# also check revive
BASE2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/revive_start_points"
for f in BASE2.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if '400080000' in txt:
        print(f"{f.name} has 400080000")
