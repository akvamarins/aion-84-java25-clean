#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skill_tree/craft_skill_tree.xml"
txt = BASE.read_text(errors='ignore')
print(txt[:10000])
