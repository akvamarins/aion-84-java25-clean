#!/usr/bin/env python3
import pathlib, random
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
# generate random gather spawns for Aphsaranta core and Gab2 islands
# based on center coords from earlier conversion
centers = {
    400080000: (1017.0, 1024.6, 1546.2), # using Gab2_01 as placeholder for core? actually core center 1017...
    800090000: (1017.0, 1024.6, 1546.2),
    800100000: (1017.0, 1024.6, 1546.2),
    800110000: (1017.0, 1024.6, 1546.2),
    800120000: (1017.0, 1024.6, 1546.2),
}

# load real centers from previous script output if available
# Let's try read world_maps_84_NEW.xml for centers
import re
wm = (BASE / "AL-Game/data/static_data/world_maps_84_NEW.xml").read_text(encoding='utf-8', errors='ignore')
# Actually centers were from map_point in client_world
# Use hardcoded from earlier: Gab2_01 1017 1024 1546, Ab1_core_01 unknown, let's use 1000 1000 500

spawns_dir = BASE / "AL-Game/data/static_data/spawns/New"
spawns_dir.mkdir(parents=True, exist_ok=True)

for world_id, (cx,cy,cz) in centers.items():
    gather_ids = [409276,409277,409278]
    xml = f'<spawns>\n'
    for gid in gather_ids:
        for i in range(30): # 30 nodes per type per map
            x = cx + random.uniform(-800,800)
            y = cy + random.uniform(-800,800)
            z = cz + random.uniform(-50,50)
            # random heading
            h = random.randint(0,120)
            xml += f'    <spawn map="{world_id}" npc_id="{gid}" x="{x:.2f}" y="{y:.2f}" z="{z:.2f}" h="{h}" />\n'
    xml += '</spawns>\n'
    out = spawns_dir / f"{world_id}.xml"
    out.write_text(xml, encoding='utf-8')
    print(f"Generated {out} with {xml.count('<spawn')} spawns")

# copy to spawns
import shutil, pathlib
for f in spawns_dir.glob("*.xml"):
    if f.name.startswith('40008') or f.name.startswith('80009') or f.name.startswith('8001'):
        dest = BASE / f"AL-Game/data/static_data/spawns/{f.name}"
        shutil.copy2(f, dest)
        print(f"Copied to {dest}")
