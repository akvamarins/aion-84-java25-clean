#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates.xml"
txt = BASE.read_text(errors='ignore')
idx = txt.find('level="80"')
print(txt[idx-200:idx+2000])
