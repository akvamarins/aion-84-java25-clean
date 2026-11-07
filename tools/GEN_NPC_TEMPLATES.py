#!/usr/bin/env python3
import pathlib
# load real mobs
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/LDF9_REAL_MOBS.txt"
lines = BASE.read_text().splitlines()
mobs=[]
for line in lines:
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    mobs.append((int(nid), name))

# generate npc_templates xml
out_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates_84_APHSAR.xml"
# base stats for lvl 85 normal mob
# we will use varying HP based on type
def gen_template(nid, name):
    # determine rank and hp
    is_boss = 'BOSS' in name or 'Named' in name
    is_named = 'Named' in name
    level = 85
    if '_80_' in name:
        level = 80
    # rank
    if is_boss:
        rank = "BOSS"
        rating = "HERO"
        hp = 150000000
        xp = 15000
    elif is_named:
        rank = "VETERAN"
        rating = "ELITE"
        hp = 60000000
        xp = 8000
    else:
        rank = "NOVICE"
        rating = "NORMAL"
        hp = 25000000
        xp = 3500
    # race guess
    if 'Drake' in name or 'Dragon' in name:
        race = "DRAGON"
    elif 'Undead' in name or 'Zombie' in name or 'Skeleton' in name:
        race = "UNDEAD"
    elif 'Elemental' in name:
        race = "ELEMENTAL"
    elif 'Fungy' in name or 'Griffon' in name or 'Fox' in name or 'Daru' in name or 'Zaif' in name or 'Rhinoce' in name or 'Worm' in name or 'Harpy' in name or 'Gorgon' in name:
        race = "MAGICALMONSTER"
    else:
        race = "LIVEMONSTER"
    # sanitize name for display: use name_desc as original, name as short
    short_name = name.split('_')[-1][:20] if '_' in name else name[:20]
    # create template
    return f'''    <npc_template npc_id="{nid}" level="{level}" name="{short_name}" name_id="0" name_desc="{name}" height="1.2" rank="{rank}" rating="{rating}" race="{race}" tribe="AGGRESSIVESINGLEMONSTER" type="MONSTER" ai="aggressive" srange="50" arange="3" adelay="1995" arate="1000" hpgauge="27" floatcorpse="true">
        <stats maxHp="{hp}" maxXp="{xp}" main_hand_attack="1200" main_hand_accuracy="1500" pdef="1200" mresist="1200" power="100" evasion="800" accuracy="500">
            <speeds walk="1.5" run="4.0" run_fight="4.5"/>
        </stats>
        <bound_radius front="1.0" side="1.0" upper="1.5"/>
    </npc_template>'''

lines_xml = ['<?xml version="1.0" encoding="UTF-8"?>', '<npc_templates>']
for nid,name in sorted(mobs):
    lines_xml.append(gen_template(nid,name))
lines_xml.append('</npc_templates>')
out_path.write_text("\n".join(lines_xml), encoding='utf-8')
print(f"Wrote {len(mobs)} templates to {out_path}")

# also generate for 859xxx ids
# load all LDF9 ids again
BASE2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/LDF9_IDS.txt"
lines2 = BASE2.read_text().splitlines()
extra=[]
for line in lines2:
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    nid=int(nid)
    if 859000 <= nid <= 860000 and ('_85_' in name or 'BOSS' in name):
        # check not already included
        if nid not in [m[0] for m in mobs]:
            extra.append((nid,name))
print(f"Extra 859xxx mobs {len(extra)}")
for nid,name in extra[:20]:
    print(nid,name)
# append them to same file? We'll create second file
out_path2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates_84_APHSAR_859.xml"
lines_xml2 = ['<?xml version="1.0" encoding="UTF-8"?>', '<npc_templates>']
for nid,name in sorted(extra):
    lines_xml2.append(gen_template(nid,name))
lines_xml2.append('</npc_templates>')
out_path2.write_text("\n".join(lines_xml2), encoding='utf-8')
print(f"Wrote {len(extra)} extra templates to {out_path2}")
