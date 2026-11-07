#!/usr/bin/env python3
import pathlib, random
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
centers = {
    800130000: (1017.0, 1024.6, 1546.2),
}
spawns_dir = BASE / "AL-Game/data/static_data/spawns"
import shutil
for world_id, (cx,cy,cz) in centers.items():
    gather_ids = [409276,409277,409278]
    xml = f'<spawns>\n'
    for gid in gather_ids:
        for i in range(30):
            x = cx + random.uniform(-800,800)
            y = cy + random.uniform(-800,800)
            z = cz + random.uniform(-50,50)
            h = random.randint(0,120)
            xml += f'    <spawn map="{world_id}" npc_id="{gid}" x="{x:.2f}" y="{y:.2f}" z="{z:.2f}" h="{h}" />\n'
    xml += '</spawns>\n'
    out = spawns_dir / f"{world_id}.xml"
    # if exists, append
    if out.exists():
        txt = out.read_text(encoding='utf-8', errors='ignore')
        txt = txt.replace('</spawns>','') + xml.replace('<spawns>\n','')
        out.write_text(txt, encoding='utf-8')
    else:
        out.write_text(xml, encoding='utf-8')
    print(f"Generated {out} with {xml.count('<spawn')} spawns")
    # also New
    (BASE / "AL-Game/data/static_data/spawns/New").mkdir(exist_ok=True)
    (BASE / f"AL-Game/data/static_data/spawns/New/{world_id}.xml").write_text(xml, encoding='utf-8')
