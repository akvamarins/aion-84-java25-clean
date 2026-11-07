#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/400080000_Aphsaranta_84_FINAL.xml"
txt = p.read_text(errors='ignore')
idx = txt.find("663194")
print(f"Found at {idx}")
if idx>=0:
    print(txt[idx-100:idx+1000])
