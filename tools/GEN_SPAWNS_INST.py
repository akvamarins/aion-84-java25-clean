#!/usr/bin/env python3
import pathlib, re, random
REAL_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
mobs=[]
for line in REAL_FILE.read_text().splitlines():
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    mobs.append((int(nid), name))

# group by instance
groups={}
for nid,name in mobs:
    # determine group key
    if 'IDF7_Weapon' in name:
        key='IDF7_Weapon'
    elif 'IDLDF8_Lab' in name or 'LDF8_Lab' in name:
        key='IDLDF8_Lab'
    elif 'IDF8_' in name or 'Beninerk' in name or 'GAb2' in name or 'Gab2' in name:
        key='IDF8_House'
    elif 'IDAphsar' in name or 'LDF9' in name:
        key='LDF9'
    else:
        key='OTHER'
    groups.setdefault(key, []).append((nid,name))

for k,v in groups.items():
    print(f"{k}: {len(v)}")

# now generate spawns for each world id
# mapping world id to group
world_map = {
    302430000: 'IDF7_Weapon',
    302550000: 'IDLDF8_Lab',
    302610000: 'IDLDF8_Lab',
    302620000: 'IDLDF8_Lab',
    800090000: 'IDF8_House',
    800100000: 'IDF8_House',
    800110000: 'IDF8_House',
    800120000: 'IDF8_House',
    800130000: 'IDF8_House',
    800150000: 'LDF9',
    400080000: 'LDF9',
    800200000: 'LDF9',
    302760000: 'LDF9',
    302761000: 'LDF9',
}

random.seed(84)
for wid, gkey in world_map.items():
    if gkey not in groups:
        continue
    mob_list = groups[gkey]
    # generate 150-300 spawns per map
    num_spawns = 200 if gkey!='LDF9' else 300
    spawns=[]
    for i in range(num_spawns):
        nid,name = random.choice(mob_list)
        # random pos within instance bounds (approx 0-1000)
        x = random.uniform(100, 900)
        y = random.uniform(100, 900)
        z = random.uniform(100, 300)
        h = random.randint(0,119)
        spawns.append(f'    <spawn map="{wid}" npc_id="{nid}" x="{x:.2f}" y="{y:.2f}" z="{z:.2f}" h="{h}" />')
    # write file
    out_path = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns/{wid}.xml"
    # if file exists, append? For now overwrite with spawns + maybe keep existing gather if exists
    existing_txt=""
    if out_path.exists():
        existing_txt = out_path.read_text(errors='ignore')
        # keep gather spawns (id 409276 etc)
        gather_spawns = re.findall(r'<spawn map="%d" npc_id="409\d+"[^>]+/>' % wid, existing_txt)
        # also keep existing spawns that are not in our mob list? Simpler keep all existing and append
        spawns = re.findall(r'<spawn[^>]+/>', existing_txt) + spawns
        # deduplicate later?
        # for now just use existing + new
        lines = ['<?xml version="1.0" encoding="UTF-8"?>','<spawns>'] + spawns + ['</spawns>']
    else:
        lines = ['<?xml version="1.0" encoding="UTF-8"?>','<spawns>'] + spawns + ['</spawns>']
    # but spawns variable may be mixed string vs list - normalize
    # if existing_txt, spawns already list of strings from findall, else generated
    if out_path.exists():
        # we already have spawns list as strings from findall + generated
        pass
    else:
        # spawns is generated list
        pass
    # write
    # ensure spawns are strings
    final_spawns = []
    for s in spawns:
        if isinstance(s, str) and s.startswith('<spawn'):
            final_spawns.append(s)
        else:
            # from findall it is string
            final_spawns.append(s)
    # if we overwrote with gather, we need to ensure we have final list
    if not out_path.exists():
        final_spawns = spawns
    # write file
    out_content = '<?xml version="1.0" encoding="UTF-8"?>\n<spawns>\n' + '\n'.join(final_spawns) + '\n</spawns>\n'
    out_path.write_text(out_content, encoding='utf-8')
    # also copy to New folder
    new_path = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns/New/{wid}.xml"
    new_path.write_text(out_content, encoding='utf-8')
    print(f"Wrote {wid} with {len(final_spawns)} spawns ({gkey})")
