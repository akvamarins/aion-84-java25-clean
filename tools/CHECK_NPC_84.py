#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates_84*.xml"):
    txt = p.read_text(errors='ignore')
    print(f"{p.name}: {len(txt)//1024}KB, starts {txt[:200]}, ends {txt[-200:]}")
    # check if has xml declaration and root
    if txt.count('<npc_templates>')!=1 or txt.count('</npc_templates>')!=1:
        print(f"  BAD root count: open {txt.count('<npc_templates>')} close {txt.count('</npc_templates>')}")
    # check for double <?xml
    if txt.count('<?xml')>1:
        print(f"  BAD double xml declaration")
