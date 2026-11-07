#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data"
for p in BASE.rglob("*combin*"):
    print(p)
    txt = p.read_text(errors='ignore')[:3000]
    print(txt[:3000])
    print("---")
