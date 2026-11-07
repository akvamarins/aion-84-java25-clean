#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items"
for p in BASE.rglob("*.xml"):
    if "item" in p.name:
        print(p.relative_to(BASE), p.stat().st_size)
