#!/usr/bin/env python3
import pathlib, os, re
base = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns"

huge_files = []
for p in base.rglob("*.xml"):
    if p.stat().st_size > 10*1024*1024: # >10MB
        huge_files.append(p)
        print(f"Huge file: {p} size={p.stat().st_size/1024/1024:.1f}MB")

# Also check all spawn files for direct <spawn> under <spawns>
print("\nChecking for direct <spawn> under <spawns>:")
for p in base.rglob("*.xml"):
    try:
        txt = p.read_text(errors='ignore')
        # Check if file has <spawns> and then directly <spawn> (not inside spawn_map)
        # Look for pattern where after <spawns> there's <spawn without intervening <spawn_map>
        # Simple check: file contains <spawns> and <spawn_map is not present but <spawn is
        if '<spawns>' in txt and '<spawn' in txt:
            # Count spawn_map
            spawn_map_count = txt.count('<spawn_map')
            # If has spawn but no spawn_map, it's direct
            if spawn_map_count == 0 and '<spawn' in txt:
                # Check if it's direct
                if re.search(r'<spawns>\s*<spawn', txt):
                    print(f"Direct spawn without map: {p} size={p.stat().st_size}")
                    print(f"  first 200 chars: {txt[:200]}")
            # Also check files where spawn appears outside spawn_map
            # Look for <spawns> ... <spawn map= or <spawn npc_id= directly
            if re.search(r'<spawns>[^<]*<spawn\s+(map|npc_id)=', txt):
                # Check if it's inside spawn_map already fixed?
                # Print if still has map attribute
                if 'map="' in txt and '<spawn_map' not in txt:
                    print(f"  STILL has map attr and no spawn_map wrapper: {p}")
    except Exception as e:
        print(f"Error {p}: {e}")

# Check for the specific file that could have 236M column - maybe it's a merged file in target or data
print("\nChecking for files with line length >1M:")
for p in base.rglob("*.xml"):
    try:
        with open(p, 'r', encoding='utf-8', errors='ignore') as f:
            for i, line in enumerate(f, 1):
                if len(line) > 1000000:
                    print(f"File {p} line {i} length {len(line)}")
                    break
    except:
        pass
