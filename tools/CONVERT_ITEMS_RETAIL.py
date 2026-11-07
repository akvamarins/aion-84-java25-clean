#!/usr/bin/env python3
import pathlib, re, sys
BASE_CLIENT = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items"
BASE_SERVER_ARMOR = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_armor_templates.xml"
BASE_SERVER_ETC = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_etc_templates.xml"
BASE_SERVER_MISC = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_misc_templates.xml"

def read_utf16(p):
    d=p.read_bytes()
    try:
        if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff':
            return d.decode('utf-16')
        return d.decode('utf-8', errors='ignore')
    except:
        return d.decode('utf-8', errors='ignore')

def get_tag(block, tag):
    m = re.search(rf'<{tag}>(.*?)</{tag}>', block, re.DOTALL)
    return m.group(1).strip() if m else None

def parse_client_items():
    items = {}
    for f in BASE_CLIENT.glob("*.xml"):
        txt = read_utf16(f)
        parts = txt.split('<client_item>')
        for part in parts[1:]:
            # quick id extract
            m = re.search(r'<id>(\d+)</id>', part)
            if not m:
                continue
            iid = int(m.group(1))
            if iid in items:
                continue
            # parse fields
            name = get_tag(part, 'name') or f"item_{iid}"
            desc = get_tag(part, 'desc') or ""
            quality = (get_tag(part, 'quality') or 'common').lower()
            level = int(get_tag(part, 'level') or 1)
            armor_type = get_tag(part, 'armor_type')
            weapon_type = get_tag(part, 'weapon_type')
            equip_slots = get_tag(part, 'equipment_slots') or ""
            price = int(get_tag(part, 'price') or 1)
            max_stack = int(get_tag(part, 'max_stack_count') or 1)
            # stats
            phys_def = get_tag(part, 'physical_defend')
            dodge = get_tag(part, 'dodge')
            mag_resist = get_tag(part, 'magical_resist')
            min_dmg = get_tag(part, 'min_damage')
            max_dmg = get_tag(part, 'max_damage')
            attack_delay = get_tag(part, 'attack_delay')
            hit_acc = get_tag(part, 'hit_accuracy')
            parry = get_tag(part, 'parry')
            mag_hit = get_tag(part, 'magical_hit_accuracy')
            phys_power = get_tag(part, 'physical_power_boost')
            # bonus attrs
            bonus1 = get_tag(part, 'bonus_attr1')
            bonus2 = get_tag(part, 'bonus_attr2')
            items[iid] = {
                'id': iid,
                'name': name,
                'desc': desc,
                'quality': quality,
                'level': level,
                'armor_type': armor_type,
                'weapon_type': weapon_type,
                'equip_slots': equip_slots,
                'price': price,
                'max_stack': max_stack,
                'phys_def': phys_def,
                'dodge': dodge,
                'mag_resist': mag_resist,
                'min_dmg': min_dmg,
                'max_dmg': max_dmg,
                'attack_delay': attack_delay,
                'hit_acc': hit_acc,
                'parry': parry,
                'mag_hit': mag_hit,
                'phys_power': phys_power,
                'bonus1': bonus1,
                'bonus2': bonus2,
                'raw': part[:2000]
            }
    return items

def get_server_ids():
    ids=set()
    for p in [BASE_SERVER_ARMOR, BASE_SERVER_ETC, BASE_SERVER_MISC]:
        if not p.exists():
            continue
        txt = p.read_text(errors='ignore')
        for m in re.finditer(r'<item_template id="(\d+)"', txt):
            ids.add(int(m.group(1)))
    return ids

print("Parsing client...")
client_items = parse_client_items()
print(f"Client total {len(client_items)}")
print("Parsing server...")
server_ids = get_server_ids()
print(f"Server total {len(server_ids)}")
missing = [iid for iid in client_items if iid not in server_ids]
print(f"Missing {len(missing)}")
# sort
missing_sorted = sorted(missing)
print(f"Sample missing high >150M: {[x for x in missing_sorted if x>150_000_000][:20]}")
# Save list
out = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/MISSING_ITEMS.txt"
out.write_text("\n".join(map(str, missing_sorted)))
print(f"Saved to {out}")

# Quality map
qmap = {
    'common': 'COMMON', 'Common': 'COMMON', 'cmmon': 'COMMON',
    'rare': 'RARE', 'Rare': 'RARE',
    'unique': 'UNIQUE', 'Unique': 'UNIQUE',
    'epic': 'EPIC', 'Epic': 'EPIC',
    'legend': 'LEGEND', 'Legend': 'LEGEND',
    'relic': 'RELIC', 'Relic': 'RELIC',
    'mythic': 'MYTHIC',
    'ancient': 'ANCIENT', 'Ancient': 'ANCIENT',
    'finality': 'FINALITY', 'Finality': 'FINALITY',
    'eternal': 'MYTHIC', 'junk': 'COMMON'
}
def map_quality(q):
    ql = q.lower()
    return qmap.get(ql, qmap.get(q, 'COMMON'))

armor_map = {'clothes':'CLOTHES','leather':'LEATHER','chain':'CHAIN','plate':'PLATE','robe':'ROBE','no_armor':'CLOTHES'}
slot_map = {
    'torso': ('JACKET', '8'),
    'leg': ('PANTS', '4096'),
    'pants': ('PANTS', '4096'),
    'shoulder': ('SHOULDERS', '2048'),
    'glove': ('GLOVES', '16'),
    'foot': ('SHOES', '32'),
    't_shirt': ('JACKET', '8'),
    'torso glove foot shoulder leg': ('JACKET', '8'),
    'main': ('SWORD', '3'), # for weapon main hand, but we'll handle weapon separately
    'main sub': ('SWORD', '3'),
    'sub': ('DAGGER', '4'), # offhand?
}
# weapon_type mapping to category and weapon_type server
# client weapon_type like 2h_spray -> server weapon_type SPRAY? Need check server weapon types for painter
# Look up painter weapons in server etc templates
txt_etc = BASE_SERVER_ETC.read_text(errors='ignore')
wt_set=set()
for m in re.finditer(r'weapon_type="([^"]+)"', txt_etc):
    wt_set.add(m.group(1))
print(f"Server weapon types: {sorted(wt_set)[:50]}")

# Generate armor templates for missing that are armor
armor_missing=[]
etc_missing=[]
for iid in missing_sorted:
    ci = client_items[iid]
    if ci['armor_type'] and ci['armor_type']!='no_armor':
        # if it has weapon_type, it's weapon -> etc
        if ci['weapon_type']:
            etc_missing.append(iid)
        else:
            armor_missing.append(iid)
    elif ci['weapon_type']:
        etc_missing.append(iid)
    else:
        # etc/misc (no armor_type or no_armor)
        etc_missing.append(iid)

print(f"Armor missing {len(armor_missing)}, etc/weapon missing {len(etc_missing)}")

# Generate XML for armor
def gen_armor_xml(ids):
    lines=['<?xml version="1.0" encoding="UTF-8"?>\n<item_templates>']
    for iid in ids:
        ci = client_items[iid]
        q = map_quality(ci['quality'])
        lvl = ci['level']
        at = armor_map.get(ci['armor_type'], 'CLOTHES')
        es = ci['equip_slots']
        cat_slot = slot_map.get(es, ('JACKET','8'))
        cat, slot = cat_slot
        # handle t_shirt etc
        name = ci['name']
        # physical_defend etc
        phys_def = ci['phys_def'] or '0'
        dodge = ci['dodge'] or '0'
        mag_res = ci['mag_resist'] or '0'
        # build modifiers
        mods=[]
        if phys_def and phys_def!='0':
            mods.append(f'<add name="PHYSICAL_DEFENSE" value="{phys_def}"/>')
        if dodge and dodge!='0':
            mods.append(f'<add name="EVASION" value="{dodge}"/>')
        if mag_res and mag_res!='0':
            mods.append(f'<add name="MAGICAL_RESIST" value="{mag_res}"/>')
        mod_str = "\n            ".join(mods) if mods else '<add name="PHYSICAL_DEFENSE" value="0"/>'
        lines.append(f'    <item_template id="{iid}" name="{name}" desc="0" name_desc="{name}" level="{lvl}" mask="4222" category="{cat}" armor_type="{at}" max_stack_count="1" item_type="NORMAL" quality="{q}" price="{ci["price"]}" race="PC_ALL" restrict="{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl}" bonus_apply="EQUIP" equipment_type="ARMOR" slot="{slot}" max_enchant="10" m_slots="1" enchant_type="NONE" exceed_enchant="true">')
        lines.append(f'        <modifiers>\n            {mod_str}\n        </modifiers>')
        lines.append(f'    </item_template>')
    lines.append('</item_templates>')
    return "\n".join(lines)

def gen_etc_xml(ids):
    lines=['<?xml version="1.0" encoding="UTF-8"?>\n<item_templates>']
    for iid in ids:
        ci = client_items[iid]
        q = map_quality(ci['quality'])
        lvl = ci['level']
        name = ci['name']
        wt = ci['weapon_type']
        if wt:
            # map weapon_type
            # client: 2h_spray -> SPRAY? check server for spray?
            # For painter spray, server might have weapon_type SPRAY or something. Let's use upper and replace.
            # e.g. 2h_spray -> SPRAY_2H ? Let's attempt to map to known server types: SWORD_1H, etc. For unknown, use BOW or GUN?
            # We'll map 2h_spray to GUN? Actually spray is painter weapon, maybe use STAFF?
            # Let's create mapping
            wmap = {
                '1h_dagger': 'DAGGER_1H',
                '1h_sword': 'SWORD_1H',
                '1h_mace': 'MACE_1H',
                '2h_sword': 'SWORD_2H',
                '2h_staff': 'STAFF_2H',
                '2h_bow': 'BOW',
                '2h_gun': 'GUN_1H',
                '2h_cannon': 'CANNON_2H',
                '2h_harp': 'HARP_2H',
                '2h_keyblade': 'KEYBLADE_2H',
                '2h_spray': 'SPRAY_2H',
                'shield': 'TOOLHOOK_1H'
            }
            server_wt = wmap.get(wt.lower(), wt.upper())
            min_d = ci['min_dmg'] or '100'
            max_d = ci['max_dmg'] or '120'
            atk_delay = ci['attack_delay'] or '1400'
            hit_acc = ci['hit_acc'] or '100'
            parry = ci['parry'] or '100'
            lines.append(f'    <item_template id="{iid}" name="{name}" desc="0" name_desc="{name}" level="{lvl}" mask="138878" category="SWORD" weapon_type="{server_wt}" attack_type="PHYSICAL" max_stack_count="1" item_type="NORMAL" quality="{q}" price="{ci["price"]}" race="PC_ALL" restrict="{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl},{lvl}" bonus_apply="EQUIP" equipment_type="WEAPON" slot="3" max_enchant="15" enchant_type="NONE">')
            lines.append(f'        <weapon_stats min_damage="{min_d}" max_damage="{max_d}" attack_speed="{atk_delay}" physical_critical="50" physical_accuracy="{hit_acc}" parry="{parry}" attack_range="1500" hit_count="2"/>')
            lines.append(f'    </item_template>')
        else:
            # etc item (material, consumable)
            lines.append(f'    <item_template id="{iid}" name="{name}" desc="0" name_desc="{name}" level="{lvl}" mask="0" category="NONE" max_stack_count="{ci["max_stack"]}" item_type="NORMAL" quality="{q}" price="{ci["price"]}" race="PC_ALL" restrict="1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1" bonus_apply="EQUIP" equipment_type="NONE" slot="0">')
            lines.append(f'    </item_template>')
    lines.append('</item_templates>')
    return "\n".join(lines)

print("Generating armor XML...")
armor_xml = gen_armor_xml(armor_missing)
armor_out = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_armor_templates_84_NEW.xml"
armor_out.write_text(armor_xml, encoding='utf-8')
print(f"Armor new file {armor_out} count {len(armor_missing)}")

print("Generating etc XML...")
etc_xml = gen_etc_xml(etc_missing)
etc_out = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_etc_templates_84_NEW.xml"
etc_out.write_text(etc_xml, encoding='utf-8')
print(f"Etc new file {etc_out} count {len(etc_missing)}")

print("Done")
