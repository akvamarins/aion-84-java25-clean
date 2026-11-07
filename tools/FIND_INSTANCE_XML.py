#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instances"
if BASE.exists():
    for p in BASE.glob("*.xml"):
        print(p.name, p.stat().st_size//1024)
        txt = p.read_text(errors='ignore')[:2000]
        print(txt[:2000])
else:
    print("No instances folder")
    # check other places
    BASE2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data"
    for p in BASE2.rglob("*instance*"):
        print(p)
