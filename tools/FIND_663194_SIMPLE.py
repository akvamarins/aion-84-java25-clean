#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
for f in BASE.glob("*.xml"):
    if "663194" in f.read_text(errors='ignore'):
        print(f"Found in {f.name}")
