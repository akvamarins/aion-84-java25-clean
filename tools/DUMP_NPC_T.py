#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates.xml"
txt = BASE.read_text(errors='ignore')
print(txt[txt.find('<npc_template'):txt.find('<npc_template')+2000])
