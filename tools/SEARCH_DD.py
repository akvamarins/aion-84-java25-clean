#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game"
# search java files for data_driven
for p in BASE.rglob("*.java"):
    try:
        txt = p.read_text(encoding='utf-8', errors='ignore')
        if 'data_driven' in txt.lower() or 'datadriven' in txt.lower():
            print(p)
    except:
        pass
