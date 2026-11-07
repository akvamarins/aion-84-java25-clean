#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/model/TribeClass.java"
txt = p.read_text()
print("FIELD_OBJECT" in txt)
# Find around
import re
for m in re.finditer(r'FIELD_OBJECT[^\n]*', txt):
    print(m.group(0))

q = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/model/templates/npc/NpcTemplateType.java"
qt = q.read_text()
print("\n--- NpcTemplateType ---")
print(qt)
