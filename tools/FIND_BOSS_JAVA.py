#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src"
for p in BASE.rglob("*.java"):
    if 'Prometun' in p.name or 'Stella' in p.name or 'Beninerk' in p.name or 'IDF7' in p.name:
        print(p)

# search for boss ai general
for p in BASE.rglob("*Boss*.java"):
    print(p)
