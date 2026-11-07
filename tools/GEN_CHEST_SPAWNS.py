#!/usr/bin/env python3
import pathlib, re, random
# chest groups
chest_groups = {
    302430000: [655269, 703807, 703808, 838232, 838247, 839264, 839265, 840188],  # Prometun
    302550000: [703810, 703811, 837975, 837982, 838050, 838051, 838054, 838055, 838056, 838057],  # Stella
    302610000: [703810, 703811, 837975, 838050],  # Stella E
    302620000: [703810, 703811, 837975, 838050],  # Stella H
    800090000: [731941, 731942, 731943, 731944, 731945, 662128, 662141],  # Beninerk
    800100000: [731941, 731942, 731943],
    800110000: [731941, 731942, 731943],
    800120000: [731941, 731942, 731943],
    800130000: [731941, 731942, 731943],
}

random.seed(84)
for wid, chest_ids in chest_groups.items():
    spawn_file = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns/{wid}.xml"
    if not spawn_file.exists():
        print(f"Spawn file {wid} not exists")
        continue
    txt = spawn_file.read_text(errors='ignore')
    # generate 5-10 chest spawns per chest type
    new_spawns=[]
    for cid in chest_ids:
        for _ in range(random.randint(2,3)):
            x = random.uniform(100, 900)
            y = random.uniform(100, 900)
            z = random.uniform(100, 300)
            h = random.randint(0,119)
            new_spawns.append(f'    <spawn map="{wid}" npc_id="{cid}" x="{x:.2f}" y="{y:.2f}" z="{z:.2f}" h="{h}" />')
    # append to existing
    # find existing spawns count
    existing = re.findall(r'<spawn[^>]+/>', txt)
    final = existing + new_spawns
    out_content = '<?xml version="1.0" encoding="UTF-8"?>\n<spawns>\n' + '\n'.join(final) + '\n</spawns>\n'
    spawn_file.write_text(out_content, encoding='utf-8')
    new_path = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns/New/{wid}.xml"
    new_path.write_text(out_content, encoding='utf-8')
    print(f"Wrote {wid} +{len(new_spawns)} chests, total {len(final)}")

# also for 800150000 etc maybe add some treasure?
# add some chests to Aphsaranta open world as hidden treasures
for wid in [400080000, 800150000]:
    spawn_file = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns/{wid}.xml"
    txt = spawn_file.read_text(errors='ignore')
    existing = re.findall(r'<spawn[^>]+/>', txt)
    new_spawns=[]
    for cid in [655269, 703807, 731941]:
        for _ in range(3):
            x = random.uniform(200, 1800)
            y = random.uniform(200, 1700)
            z = random.uniform(1500, 1590)
            h = random.randint(0,119)
            new_spawns.append(f'    <spawn map="{wid}" npc_id="{cid}" x="{x:.2f}" y="{y:.2f}" z="{z:.2f}" h="{h}" />')
    final = existing + new_spawns
    out_content = '<?xml version="1.0" encoding="UTF-8"?>\n<spawns>\n' + '\n'.join(final) + '\n</spawns>\n'
    spawn_file.write_text(out_content, encoding='utf-8')
    new_path = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns/New/{wid}.xml"
    new_path.write_text(out_content, encoding='utf-8')
    print(f"Wrote {wid} +{len(new_spawns)} treasure chests")
