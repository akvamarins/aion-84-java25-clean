#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data"
for p in BASE.rglob("*.xml"):
    if 'recipe' in p.name.lower() or 'craft' in p.name.lower() or 'combin' in p.name.lower():
        print(p)
