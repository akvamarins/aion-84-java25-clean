#!/usr/bin/env python3
import pathlib, re
root = pathlib.Path.home() / "Documents" / "Aion84-JAVA25-Clean"

# Find TribeClass, NpcTemplateType, WeaponType
for p in root.rglob("TribeClass.java"):
    txt = p.read_text()
    # ensure FIELD_OBJECT exists
    if "FIELD_OBJECT" not in txt:
        # insert before }
        txt = txt.replace("FIELD_OBJECT_ALL", "FIELD_OBJECT_ALL,\n\tFIELD_OBJECT")
        p.write_text(txt)
        print(f"Patched {p} FIELD_OBJECT")
    else:
        print(f"{p} already has FIELD_OBJECT")

for p in root.rglob("NpcTemplateType.java"):
    txt = p.read_text()
    if "CHEST" not in txt:
        txt = txt.replace("NONE", "NONE,\n\tCHEST,\n\tSUMMONED")
        p.write_text(txt)
        print(f"Patched {p} CHEST,SUMMONED")
    else:
        print(f"{p} already has CHEST")

for p in root.rglob("WeaponType.java"):
    txt = p.read_text()
    # Check for 2H_ORB
    if "2H_ORB" not in txt and "ORB_2H" in txt:
        print(f"{p} has ORB_2H but missing 2H_ORB - need alias")
        # Add 2H_ORB as alias or new enum - simplest add new
        # We'll add at end
        if "TOOLROD_2H" in txt:
            txt = txt.replace("TOOLROD_2H", "TOOLROD_2H,\n\t_2H_ORB(\"2H_ORB\"),\n\t_2H_POLEARM(\"2H_POLEARM\")")
    # Actually check if enum uses String value - beyond may use simple enum
    print(f"WeaponType at {p}: {txt[:500]}")
