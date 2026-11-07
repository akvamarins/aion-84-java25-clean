#!/usr/bin/env python3
import pathlib, random, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns/400080000.xml"
txt = BASE.read_text(errors='ignore')
# count existing
existing = len(re.findall(r'<spawn ', txt))
print(f"Existing spawns {existing}")

# load mobs
MOBS_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/LDF9_REAL_MOBS.txt"
mobs=[]
for line in MOBS_FILE.read_text().splitlines():
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    mobs.append((int(nid), name))

# gather positions to use as base
gather_positions=[]
for m in re.finditer(r'x="([^"]+)" y="([^"]+)" z="([^"]+)"', txt):
    gather_positions.append((float(m.group(1)), float(m.group(2)), float(m.group(3))))

print(f"Gather positions {len(gather_positions)}")

# generate mob spawns: for each mob type, 2-4 spawns near random gather positions
new_spawns=[]
random.seed(84)
for nid,name in mobs:
    # skip bosses for now, spawn 1 each
    is_boss = 'BOSS' in name
    count = 1 if is_boss else random.randint(2,3)
    for _ in range(count):
        # pick random gather pos and offset
        gx,gy,gz = random.choice(gather_positions)
        x = gx + random.uniform(-150,150)
        y = gy + random.uniform(-150,150)
        z = gz + random.uniform(-5,10)
        h = random.randint(0,119)
        new_spawns.append(f'    <spawn map="400080000" npc_id="{nid}" x="{x:.2f}" y="{y:.2f}" z="{z:.2f}" h="{h}" />')

print(f"Generating {len(new_spawns)} new mob spawns")

# append to file before </spawns>
# read file and insert before closing tag
if '</spawns>' in txt:
    new_txt = txt.replace('</spawns>', '\n'.join(new_spawns) + '\n</spawns>')
else:
    new_txt = txt + '\n' + '\n'.join(new_spawns) + '\n</spawns>'

BASE.write_text(new_txt, encoding='utf-8')
print(f"New total spawns {len(re.findall(r'<spawn ', new_txt))}")
# also copy to New folder
NEW_PATH = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns/New/400080000.xml"
NEW_PATH.write_text(new_txt, encoding='utf-8')
print(f"Copied to New")
