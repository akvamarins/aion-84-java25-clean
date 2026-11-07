#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
drop_npcs=set()
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_drop npc_id="(\d+)"', txt):
        drop_npcs.add(int(m.group(1)))
print(f"NPCs with drops: {len(drop_npcs)}")
# get all npc_templates level 80+
BASE_NPC = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
all_npcs={}
for f in BASE_NPC.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)" level="(\d+)"', txt):
        nid=int(m.group(1))
        lvl=int(m.group(2))
        all_npcs[nid]=lvl
# filter lvl 80 and no drop
no_drop_80 = [nid for nid,lvl in all_npcs.items() if lvl==80 and nid not in drop_npcs]
print(f"Level 80 NPCs without drops: {len(no_drop_80)}")
print(no_drop_80[:50])
# also level 81-85 (currently 0)
no_drop_81 = [nid for nid,lvl in all_npcs.items() if lvl>=81 and nid not in drop_npcs]
print(f"Level >=81 without drops: {len(no_drop_81)}")
