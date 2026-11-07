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

# define drop items for Aphsaranta
# Common materials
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

# rare gear - we will use some high level armor/weapons from 8.4 that exist
# we know 100xxx etc are weapons, 110xxx etc armor
# Let's pick some generic ultimate items that we know exist: from earlier conversion, ids like 100000xxx? Let's use ids from new items file: we have 6k new etc items, but we need specific ids
# For simplicity, use ids that we know exist: 152000000 range is materials, for gear use 100000000+? Let's check one ultimate weapon id from new file
# We'll just use placeholder rare drops with ids that exist in server: we have 102220xxx etc? Let's search
import re
BASE_ITEMS = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_etc_templates_84_NEW.xml"
txt = BASE_ITEMS.read_text(errors='ignore')
# find first few weapon ids
ids = re.findall(r'<item_template id="(\d+)"', txt)[:10]
print(ids)
# use those as rare drops
rare_drops = []
for iid in ids[:5]:
    rare_drops.append((int(iid), f"Rare_8.4_{iid}", 2.0))

# also add manastones and enchantment stones
manastones = [
    (167000196, "Manastone: HP +95", 10.0),
    (167000197, "Manastone: Crit Strike +17", 10.0),
    (166020045, "Ancient Enchantment Stone", 5.0),
    (166020044, "Legendary Enchantment Stone", 3.0),
]

out_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/400080000_Aphsaranta.xml"
lines_xml = ['<?xml version="1.0" encoding="UTF-8"?>', '<npc_drops>']
for nid,name in sorted(mobs):
    is_boss = 'BOSS' in name or 'Named' in name
    lines_xml.append(f'    <npc_drop npc_id="{nid}">')
    # common materials group
    lines_xml.append(f'        <drop_group name="APHSARANTA_MATERIALS" race="PC_ALL">')
    for item_id, item_name, chance in common_materials:
        lines_xml.append(f'            <drop item_id="{item_id}" chance="{chance}" min_amount="1" max_amount="2" no_reduce="false" eachmember="false" name="{item_name}"/>')
    lines_xml.append('        </drop_group>')
    # manastones
    lines_xml.append(f'        <drop_group name="APHSARANTA_MANASTONES" race="PC_ALL">')
    for item_id, item_name, chance in manastones:
        lines_xml.append(f'            <drop item_id="{item_id}" chance="{chance}" min_amount="1" max_amount="1" no_reduce="false" eachmember="false" name="{item_name}"/>')
    lines_xml.append('        </drop_group>')
    if is_boss or 'Named' in name:
        lines_xml.append(f'        <drop_group name="APHSARANTA_RARE" race="PC_ALL">')
        for item_id, item_name, chance in rare_drops:
            lines_xml.append(f'            <drop item_id="{item_id}" chance="{chance*2}" min_amount="1" max_amount="1" no_reduce="false" eachmember="false" name="{item_name}"/>')
        # add ultimate gear boxes
        lines_xml.append(f'            <drop item_id="188057266" chance="5.0" min_amount="1" max_amount="1" no_reduce="false" eachmember="false" name="Ultimate Box"/>')
        lines_xml.append('        </drop_group>')
    lines_xml.append('    </npc_drop>')

lines_xml.append('</npc_drops>')
out_path.write_text("\n".join(lines_xml), encoding='utf-8')
print(f"Wrote {len(mobs)} npc_drop entries to {out_path}")
