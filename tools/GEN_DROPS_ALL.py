#!/usr/bin/env python3
import pathlib
# load all real mobs
REAL_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
mobs=[]
for line in REAL_FILE.read_text().splitlines():
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    mobs.append((int(nid), name))

# group
groups={
    'IDF7_Weapon': [m for m in mobs if 'IDF7_Weapon' in m[1]],
    'IDLDF8_Lab': [m for m in mobs if 'IDLDF8_Lab' in m[1] or 'LDF8_Lab' in m[1]],
    'IDF8_House': [m for m in mobs if 'IDF8_' in m[1] or 'Gab2' in m[1]],
    'LDF9': [m for m in mobs if 'LDF9' in m[1] or 'IDAphsar' in m[1]],
}

# common materials
common_materials = [
    (152003070, "Aphsaranta Plant", 15.0),
    (152003071, "Aphsaranta Herb", 15.0),
    (152003072, "Aphsaranta Metal", 15.0),
    (152029317, "Aphsaranta Material 317", 8.0),
    (152029318, "Aphsaranta Material 318", 8.0),
    (152080221, "Aphsaranta Material 221", 8.0),
    (152080222, "Aphsaranta Material 222", 8.0),
    (188120225, "material_LDF9_eo_piece", 5.0),
]
manastones = [
    (167000196, "Manastone: HP +95", 10.0),
    (167000197, "Manastone: Crit Strike +17", 10.0),
    (166020045, "Ancient Enchantment Stone", 5.0),
    (166020044, "Legendary Enchantment Stone", 3.0),
]
# rare drops per instance
rare_idf7 = [
    (100002443, "Ultimate Prometun Sword", 2.5),
    (100002444, "Ultimate Prometun Dagger", 2.5),
    (100002445, "Ultimate Prometun Mace", 2.5),
    (188057266, "Ultimate Box", 5.0),
]
rare_lab = [
    (100050307, "Stella Ultimate Armor", 2.0),
    (100050319, "Stella Ultimate Weapon", 2.0),
    (188057266, "Ultimate Box", 5.0),
]
rare_house = [
    (100002446, "Beninerk Ultimate Staff", 2.0),
    (100002447, "Beninerk Ultimate Bow", 2.0),
    (188057266, "Ultimate Box", 5.0),
]
rare_ldf9 = [
    (100050320, "Aphsaranta Ultimate", 2.0),
    (188057266, "Ultimate Box", 5.0),
]

def gen_drop_file(filename, mob_list, rare_list, kinah_min=800000, kinah_max=1500000):
    out_path = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/{filename}"
    lines=['<?xml version="1.0" encoding="UTF-8"?>','<npc_drops>']
    for nid,name in sorted(mob_list):
        is_boss = 'BOSS' in name or 'Boss' in name or 'Named' in name or 'Nmd' in name
        lines.append(f'    <npc_drop npc_id="{nid}">')
        lines.append(f'        <drop_group name="APHSARANTA_MATERIALS" race="PC_ALL">')
        for item_id, item_name, chance in common_materials:
            lines.append(f'            <drop item_id="{item_id}" chance="{chance}" min_amount="1" max_amount="2" no_reduce="false" eachmember="false" name="{item_name}"/>')
        lines.append('        </drop_group>')
        lines.append(f'        <drop_group name="APHSARANTA_MANASTONES" race="PC_ALL">')
        for item_id, item_name, chance in manastones:
            lines.append(f'            <drop item_id="{item_id}" chance="{chance}" min_amount="1" max_amount="1" no_reduce="false" eachmember="false" name="{item_name}"/>')
        lines.append('        </drop_group>')
        # kinah
        lines.append(f'        <drop_group name="KINAH" race="PC_ALL">')
        lines.append(f'            <drop item_id="182400001" chance="100.0" min_amount="{kinah_min}" max_amount="{kinah_max}" no_reduce="false" eachmember="false" name="Kinah"/>')
        lines.append('        </drop_group>')
        if is_boss:
            lines.append(f'        <drop_group name="RARE" race="PC_ALL">')
            for item_id, item_name, chance in rare_list:
                lines.append(f'            <drop item_id="{item_id}" chance="{chance*2}" min_amount="1" max_amount="1" no_reduce="false" eachmember="false" name="{item_name}"/>')
            lines.append('        </drop_group>')
        lines.append('    </npc_drop>')
    lines.append('</npc_drops>')
    out_path.write_text("\n".join(lines), encoding='utf-8')
    print(f"Wrote {filename} with {len(mob_list)} entries")

gen_drop_file("302430000_Prometun_Workshop.xml", groups['IDF7_Weapon'], rare_idf7, 1000000, 2000000)
gen_drop_file("302550000_Stella_Lab.xml", groups['IDLDF8_Lab'], rare_lab, 1000000, 2000000)
gen_drop_file("800090000_Beninerk.xml", groups['IDF8_House'], rare_house, 1000000, 2000000)
gen_drop_file("400080000_Aphsaranta.xml", groups['LDF9'], rare_ldf9, 800000, 1500000)
# also for 800150000 etc use same as LDF9
gen_drop_file("800150000_Aphsaranta_Open.xml", groups['LDF9'], rare_ldf9, 800000, 1500000)
