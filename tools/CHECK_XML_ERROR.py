#!/usr/bin/env python3
import pathlib
# Check npc_templates.xml around row 97740
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates.xml"
# read line 97740
with open(BASE, 'r', encoding='utf-8', errors='ignore') as f:
    for i, line in enumerate(f,1):
        if 97730 <= i <= 97750:
            print(f"{i}: {line[:500]}")
