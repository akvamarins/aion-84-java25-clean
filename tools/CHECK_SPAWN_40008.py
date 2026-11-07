#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns"
for f in BASE.glob("*400080000*"):
    print(f)
    txt = f.read_text(errors='ignore')
    print(txt[:5000])
