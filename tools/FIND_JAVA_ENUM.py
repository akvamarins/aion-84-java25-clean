#!/usr/bin/env python3
import pathlib, re
root = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for f in root.rglob("*.java"):
    if "TribeClass" in f.name or "NpcTemplateType" in f.name or "NpcType" in f.name:
        print(f)

# Search for enum definitions
for f in root.rglob("TribeClass.java"):
    print("\n---", f)
    txt = f.read_text()[:10000]
    print(txt[:5000])

for f in root.rglob("*.java"):
    try:
        if "enum TribeClass" in f.read_text()[:20000]:
            print("Found in", f)
    except: pass
