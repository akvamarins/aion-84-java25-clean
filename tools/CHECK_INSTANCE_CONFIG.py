#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instance_cooltimes/instance_cooltimes.xml"
txt = BASE.read_text(errors='ignore')
# check for our maps
for mid in [302430000,302550000,302610000,302620000,800090000,800100000,800110000,800120000,800130000,400080000]:
    if str(mid) in txt:
        print(f"{mid} found in cooltimes")
    else:
        print(f"{mid} NOT in cooltimes - заглушка")

BASE2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instance_exit/instance_exit.xml"
txt2 = BASE2.read_text(errors='ignore')
for mid in [302430000,302550000,800090000]:
    if str(mid) in txt2:
        print(f"{mid} found in exit")
    else:
        print(f"{mid} NOT in exit")
