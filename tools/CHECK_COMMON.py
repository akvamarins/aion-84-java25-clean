#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/common_drop_groups.xml"
txt = p.read_text(errors='ignore')
if '663194' in txt:
    print("Found in common_drop_groups")
else:
    print("Not in common_drop_groups")
