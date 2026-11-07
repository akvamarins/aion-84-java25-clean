#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/ai"
for p in BASE.rglob("*.java"):
    if 'IDF7' in p.name or 'LDF8' in p.name or 'Stella' in p.name or 'Prometun' in p.name or 'Beninerk' in p.name:
        print(p)

# also check ai folder structure
for p in BASE.rglob("*.xml"):
    if 'boss' in p.name.lower():
        print(p)

# list ai folder
for p in BASE.iterdir():
    print(p.name)
