#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/global_types.xsd"
txt = p.read_text()
print("Has FIELD_OBJECT:", "FIELD_OBJECT" in txt)
# Also check npcs.xsd for CHEST
q = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npcs.xsd"
qt = q.read_text()
print("Has CHEST in npcs.xsd:", "CHEST" in qt)
# Extract NpcTemplateType enums
import re
m = re.search(r'<xs:simpleType name="NpcTemplateType">.*?</xs:simpleType>', qt, flags=re.DOTALL)
if m:
    print(m.group(0)[:1000])
