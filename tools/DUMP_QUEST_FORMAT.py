#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/quest_data/quest_data.xml"
txt = BASE.read_text(errors='ignore')
print(txt[:2000])
