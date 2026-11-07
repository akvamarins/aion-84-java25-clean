#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items"
for f in BASE.glob("*.xml"):
    print(f.name, f.stat().st_size)
    txt = f.read_text(errors='ignore')[:2000]
    print(txt[:500])
    print("---")
