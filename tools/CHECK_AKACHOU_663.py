#!/usr/bin/env python3
import pathlib
for f in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/akachou*.xml"):
    txt = f.read_text(errors='ignore')
    if "663194" in txt:
        print(f"Found 663194 in {f.name}")
    if "66319" in txt:
        print(f"Found 66319 prefix in {f.name}")
print("Done")
