#!/usr/bin/env python3
import pathlib, re
root = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data"
# Find XSD files containing TribeClass and NpcTemplateType
for xsd in root.rglob("*.xsd"):
    try:
        txt = xsd.read_text()[:100000]
        if "TribeClass" in txt or "NpcTemplateType" in txt or "FIELD_OBJECT" in txt:
            print(f"=== {xsd.relative_to(root)} ===")
            # grep lines
            for i,line in enumerate(txt.splitlines()):
                if "TribeClass" in line or "FIELD_OBJECT" in line or "CHEST" in line or "NpcTemplateType" in line:
                    if i<200:
                        print(line.strip()[:300])
            print()
    except: pass

# Also scan npc_templates.xsd specifically
for cand in [root / "static_data/npcs/npc_templates/npc_templates.xsd", root / "static_data/global_types.xsd"]:
    if cand.exists():
        print(f"\n---- FULL {cand} ----\n", cand.read_text()[:20000])
