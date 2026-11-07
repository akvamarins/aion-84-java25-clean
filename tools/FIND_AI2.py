#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/ai2"
for p in BASE.rglob("*.java"):
    txt = p.read_text(errors='ignore')
    if '302430000' in txt or '302550000' in txt or 'IDF7_Weapon' in txt or 'Stella' in txt:
        print(p)
        print(txt[:2000])
        print("---")

# list ai2 folder
for p in pathlib.Path(BASE).iterdir():
    print(p.name)
