#!/usr/bin/env python3
import os, glob
base = os.path.expanduser("~/Downloads/aion_extracted")
patterns = ["*skill*", "*item*", "*npc*", "*quest*", "*.xml", "models.mesh", "*.geo"]
found = []
for root,dirs,files in os.walk(base):
    for f in files:
        low=f.lower()
        if any(p in low for p in ["skill","item","npc","quest","world","level"]):
            fp=os.path.join(root,f)
            rel=os.path.relpath(fp, base)
            if len(found)<200:
                found.append(rel)
            # print
        if f.lower().endswith(('.xml','.mesh','.geo')):
            if 'skill' in low or 'item' in low or 'npc' in low or 'quest' in low or 'world' in low:
                fp=os.path.join(root,f)
                rel=os.path.relpath(fp, base)
                print(rel)

print("\n--- sample ---")
for r in found[:100]:
    print(r)

# also check for Data folder structure
for name in ["skill_data.xml","item_data.xml","npc_data.xml","quest_data.xml","world_maps.xml"]:
    matches=glob.glob(os.path.join(base,"**",name), recursive=True)
    print(f"\n{name}: {matches[:5]}")
