#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/instance"
for p in BASE.glob("**/*.java"):
    txt = p.read_text(errors='ignore')
    if '302550000' in txt or '302430000' in txt or '800090000' in txt or '302610000' in txt:
        print(f"Found in {p}")
        print(txt[:2000])
