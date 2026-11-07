#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/instance"
for p in BASE.rglob("*.java"):
    if 'Prometun' in p.name or 'Stella' in p.name or 'Beninerk' in p.name or 'IDF7' in p.name or 'IDF8' in p.name or 'LDF8' in p.name:
        print(p)
# list all handlers
for p in BASE.rglob("*.java"):
    print(p.name)
    # break after 20
    #if len(list(BASE.rglob("*.java")))>20:
    #    break
