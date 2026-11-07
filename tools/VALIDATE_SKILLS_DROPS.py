#!/usr/bin/env python3
import pathlib, xml.etree.ElementTree as ET
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_skills/npc_skills.xml"
try:
    ET.parse(str(BASE))
    print("npc_skills.xml well-formed")
except Exception as e:
    print(f"ERROR: {e}")
    txt = BASE.read_text(errors='ignore')
    print(f"open npc_skill_templates {txt.count('<npc_skill_templates')} close {txt.count('</npc_skill_templates>')}")
    print(f"open npcskills {txt.count('<npcskills')} close {txt.count('</npcskills>')}")
    # find last 500 chars
    print(txt[-1000:])

# also check drops
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/*.xml"):
    try:
        ET.parse(str(p))
    except Exception as e:
        print(f"BAD DROP {p.name}: {e}")
