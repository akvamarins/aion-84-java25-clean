#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates.xml"
# check for .bak
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/*.bak*"):
    print(p, p.stat().st_size//1024//1024, "MB")

# Validate xml well-formed using python xml parser
import xml.etree.ElementTree as ET
try:
    ET.parse(str(BASE))
    print("npc_templates.xml is well-formed")
except Exception as e:
    print(f"npc_templates.xml ERROR: {e}")
    # find position
    txt = BASE.read_text(errors='ignore')
    # try to find broken tag
    # count open/close npc_template
    print(f"open {txt.count('<npc_template')} close {txt.count('</npc_template>')}")
