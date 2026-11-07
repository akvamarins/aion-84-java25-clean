#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instance_exit/instance_exit.xml"
txt = BASE.read_text(errors='ignore')
for mid in [302430000,302550000,302610000,302620000,800090000]:
    idx = txt.find(str(mid))
    if idx!=-1:
        print(txt[idx-100:idx+500])
    else:
        print(f"{mid} not found")
