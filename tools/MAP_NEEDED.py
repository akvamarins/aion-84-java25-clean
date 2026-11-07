#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
mapping={}
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    parts = txt.split('<client_item>')
    for part in parts[1:]:
        m_id = re.search(r'<id>(\d+)</id>', part)
        m_name = re.search(r'<name>([^<]+)</name>', part)
        if m_id and m_name:
            mapping[m_name.group(1)] = int(m_id.group(1))
# check needed materials
needed = [
    "ldf9_mission_extraction_01",
    "material_LDF9_main_item_eo",
    "material_LDF9_skill_stone_hc_key_01",
    "material_LDF9_devanion_property_hc_key_01",
    "material_LDF9_sacredstone_level_up_hc_key_01",
    "material_LDF9_hc_bottle_01",
    "berry_ldf7_gather_a_80a",
    "herb_ldf7_gather_a_80a",
]
for k in needed:
    print(f"{k} -> {mapping.get(k, 'NOT FOUND')}")

# also find wrap_craft_look_aphsar_weapon_01 product
print(f"wrap_craft_look_aphsar_weapon_01 -> {mapping.get('wrap_craft_look_aphsar_weapon_01')}")
