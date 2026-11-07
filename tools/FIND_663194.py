#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if '663194' in txt:
        print(f"Found 663194 in {f.name}")
