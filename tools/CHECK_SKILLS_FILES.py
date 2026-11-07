#!/usr/bin/env python3
import pathlib, subprocess, os, time
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
# clean cache
import shutil
cache = base / "AL-Game/cache"
if cache.exists():
    shutil.rmtree(cache)
print("cache cleared")
# ensure skills.xsd still has damage (keep it for future)
xsd = base / "AL-Game/data/static_data/skills/skills.xsd"
txt = xsd.read_text(encoding='utf-8')
if 'name="damage"' not in txt:
    print("WARN: damage not in xsd, patching...")
else:
    print("xsd has damage - ok")
# list skills files
skills_dir = base / "AL-Game/data/static_data/skills"
for f in skills_dir.glob("*.xml"):
    print(f.name, f.stat().st_size//1024, "KB")
