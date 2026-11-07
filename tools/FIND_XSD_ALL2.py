#!/usr/bin/env python3
import pathlib, os
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
# Find all skills.xsd copies including target
for f in base.rglob("skills.xsd"):
    print(f, f.stat().st_size)
    txt = f.read_text(errors='ignore')
    print("  damage:", "damage" in txt, "count", txt.count("damage"))
# Check if there is a merged xml file that contains XSD reference?
# Also check cache for static_data
cache = base / "AL-Game/cache"
if cache.exists():
    for f in cache.rglob("*"):
        if "skill" in f.name.lower():
            print("cache file:", f)
