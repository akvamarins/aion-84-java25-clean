#!/usr/bin/env python3
import pathlib
MISSING_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/MISSING_84.txt"
mobs=[]
for line in MISSING_FILE.read_text().splitlines():
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    mobs.append((int(nid), name))

def gen_template(nid, name):
    is_boss = 'BOSS' in name or 'Boss' in name
    is_named = 'Named' in name or 'Nmd' in name or 'NMD' in name or 'Chief' in name
    # level guess
    level = 80
    if '_85_' in name or '85_An' in name or '85_Ah' in name:
        level = 85
    elif '_80_' in name:
        level = 80
    elif '80_Ae' in name or '80_Ah' in name or '80_An' in name:
        level = 80
    else:
        # guess from id range
        if 650000 <= nid <= 660000:
            level = 80  # IDF7 Weapon 80
        elif 663000 <= nid <= 664000:
            level = 85 if '_85_' in name else 80
        elif 859000 <= nid <= 860000:
            level = 85
        else:
            level = 80

    if is_boss:
        rank = "BOSS"
        rating = "HERO"
        hp = 200000000
        xp = 20000
    elif is_named:
        rank = "VETERAN"
        rating = "ELITE"
        hp = 70000000 if level==85 else 50000000
        xp = 10000
    else:
        rank = "NOVICE"
        rating = "NORMAL"
        hp = 45000000 if level==85 else 30000000
        xp = 5000 if level==85 else 3500

    if 'Drake' in name or 'Dragon' in name:
        race = "DRAGON"
    elif 'Undead' in name or 'Zombie' in name:
        race = "UNDEAD"
    elif 'Elemental' in name:
        race = "ELEMENTAL"
    elif 'Lizard' in name or 'Daru' in name or 'Zaif' in name or 'Rhinoce' in name:
        race = "LIVEMONSTER"
    else:
        race = "MAGICALMONSTER"

    short_name = name.split('_')[-1][:20] if '_' in name else name[:20]
    # escape quotes
    short_name = short_name.replace('"','')
    name_desc = name.replace('"','')
    return f'''    <npc_template npc_id="{nid}" level="{level}" name="{short_name}" name_id="0" name_desc="{name_desc}" height="1.2" rank="{rank}" rating="{rating}" race="{race}" tribe="AGGRESSIVESINGLEMONSTER" type="MONSTER" ai="aggressive" srange="50" arange="3" adelay="1995" arate="1000" hpgauge="27" floatcorpse="true">
        <stats maxHp="{hp}" maxXp="{xp}" main_hand_attack="{1200 if level==80 else 2500}" main_hand_accuracy="{1500 if level==80 else 2000}" pdef="{1200 if level==80 else 2500}" mresist="{1200 if level==80 else 2500}" power="100" evasion="{800 if level==80 else 1200}" accuracy="{500 if level==80 else 800}">
            <speeds walk="1.5" run="4.0" run_fight="4.5"/>
        </stats>
        <bound_radius front="1.0" side="1.0" upper="1.5"/>
    </npc_template>'''

out_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates_84_MISSING_2066.xml"
lines=['<?xml version="1.0" encoding="UTF-8"?>','<npc_templates>']
for nid,name in sorted(mobs):
    lines.append(gen_template(nid,name))
lines.append('</npc_templates>')
out_path.write_text("\n".join(lines), encoding='utf-8')
print(f"Wrote {len(mobs)} templates to {out_path}")
