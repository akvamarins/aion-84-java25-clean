#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_skills"
for p in BASE.glob("*.xml"):
    print(p.name, p.stat().st_size//1024, "KB")

# check one
SAMPLE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_skills/npc_skills.xml"
txt = SAMPLE.read_text(errors='ignore')
print(txt[:5000])
