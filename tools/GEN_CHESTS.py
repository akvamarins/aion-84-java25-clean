#!/usr/bin/env python3
import pathlib, re
# list of chest ids found
chest_ids = [
    (655269, "IDF7_Weapon_S_Box"),
    (662128, "IDF8_Dragon_Altar_F_Boom_Box_01"),
    (662141, "IDF8_Dragon_Altar_E_F_Boom_Box_01"),
    (703807, "IDF7_Weapon_Unexpected_Treasure"),
    (703808, "IDF7_Weapon_H_Unexpected_Treasure"),
    (703810, "IDLDF8_Lab_E_Unexpected_Treasure"),
    (703811, "IDLDF8_Lab_Unexpected_Treasure"),
    (731941, "LDF8_FOBJ_Stella_Box01"),
    (731942, "LDF8_FOBJ_Stella_Box02"),
    (731943, "IDF8_Mission03_FOBJ_Stella_Box01"),
    (731944, "IDF8_Mission03_FOBJ_Stella_Box02"),
    (731945, "IDF8_Mission03_FOBJ_Stella_Box03"),
    (837975, "IDLDF8_LAB_B2_Box"),
    (837982, "IDLDF8_LAB_B2_Box_02"),
    (838050, "IDLDF8_Lab_GetReward"),
    (838051, "IDLDF8_Lab_GetReward_D"),
    (838054, "IDLDF8_Lab_FOBJ_MatBox"),
    (838055, "IDLDF8_Lab_FOBJ_EggBox"),
    (838056, "IDLDF8_LAB_E_B2_Box"),
    (838057, "IDLDF8_LAB_E_B2_Box_02"),
    (838232, "IDF7_Weapon_H_TreasureBox"),
    (838247, "IDF7_Weapon_H_TreasureBox_02"),
    (839264, "IDF7_Weapon_H_TreasureBox_03"),
    (839265, "IDF7_Weapon_H_TreasureBox_04"),
    (840188, "IDF7_Weapon_H_PC_TreasureBox"),
]

# generate npc templates for chests
out_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates_84_CHESTS.xml"
lines=['<?xml version="1.0" encoding="UTF-8"?>','<npc_templates>']
for nid,name in chest_ids:
    lines.append(f'''    <npc_template npc_id="{nid}" level="1" name="{name}" name_id="0" name_desc="{name}" height="1.0" rank="NOVICE" rating="NORMAL" race="NONE" tribe="FIELD_OBJECT" type="CHEST" ai="chest" srange="0" arange="0" adelay="0" arate="0" hpgauge="1">
        <stats maxHp="1000" maxXp="0" main_hand_attack="0" main_hand_accuracy="0" pdef="0" mresist="0" power="0" evasion="0" accuracy="0">
            <speeds walk="0" run="0" run_fight="0"/>
        </stats>
        <bound_radius front="0.5" side="0.5" upper="0.5"/>
    </npc_template>''')
lines.append('</npc_templates>')
out_path.write_text("\n".join(lines), encoding='utf-8')
print(f"Wrote {len(chest_ids)} chest templates")

# generate drops for chests
drop_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/CHESTS_84.xml"
lines=['<?xml version="1.0" encoding="UTF-8"?>','<npc_drops>']
for nid,name in chest_ids:
    lines.append(f'    <npc_drop npc_id="{nid}">')
    lines.append(f'        <drop_group name="CHEST_ULTIMATE" race="PC_ALL">')
    lines.append(f'            <drop item_id="188057266" chance="20.0" min_amount="1" max_amount="1" no_reduce="false" eachmember="false" name="Ultimate Box"/>')
    lines.append(f'            <drop item_id="152003070" chance="50.0" min_amount="2" max_amount="5" no_reduce="false" eachmember="false" name="Aphsaranta Plant"/>')
    lines.append(f'            <drop item_id="166020045" chance="30.0" min_amount="1" max_amount="2" no_reduce="false" eachmember="false" name="Ancient Enchantment Stone"/>')
    lines.append(f'            <drop item_id="166020044" chance="10.0" min_amount="1" max_amount="1" no_reduce="false" eachmember="false" name="Legendary Enchantment Stone"/>')
    lines.append(f'            <drop item_id="182400001" chance="100.0" min_amount="1000000" max_amount="3000000" no_reduce="false" eachmember="false" name="Kinah"/>')
    lines.append(f'        </drop_group>')
    lines.append(f'    </npc_drop>')
lines.append('</npc_drops>')
drop_path.write_text("\n".join(lines), encoding='utf-8')
print(f"Wrote chest drops {drop_path}")

# also add to chest_templates.xml
CHEST_TEMPL = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/chests/chest_templates.xml"
txt = CHEST_TEMPL.read_text(errors='ignore')
new_entries=[]
for nid,name in chest_ids:
    if str(nid) not in txt:
        new_entries.append(f'    <chest npcid="{nid}"><keyitem id="1" itemid="0" quantity="1"/></chest>')
if new_entries:
    txt = txt.replace('</chest_templates>', '\n'.join(new_entries) + '\n</chest_templates>')
    CHEST_TEMPL.write_text(txt, encoding='utf-8')
    print(f"Added {len(new_entries)} to chest_templates.xml")
else:
    print("All chests already in chest_templates.xml")
