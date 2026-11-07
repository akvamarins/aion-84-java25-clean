#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items/client_combine_recipe.xml"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
txt = read_utf16(BASE)

# build item mapping
ITEM_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items"
mapping={}
for f in ITEM_BASE.glob("*.xml"):
    t = read_utf16(f)
    parts = t.split('<client_item>')
    for part in parts[1:]:
        m_id = re.search(r'<id>(\d+)</id>', part)
        m_name = re.search(r'<name>([^<]+)</name>', part)
        if m_id and m_name:
            mapping[m_name.group(1)] = int(m_id.group(1))

# skill mapping
skill_map = {
    'convert': 40009,
    'handiwork': 40001,
    'highcraft': 40011,
    'aethercraft': 40002,
    'cooking': 40003,
    'armorsmith': 40004,
    'tailor': 40005,
    'weaponsmith': 40006,
    'alchemy': 40007,
    'handicraft': 40001,
}

recipes=[]
for part in txt.split('<client_combine_recipe>')[1:]:
    m_id = re.search(r'<id>(\d+)</id>', part)
    if not m_id:
        continue
    rid = int(m_id.group(1))
    if rid < 155205159:  # only Aphsaranta 8.4+
        continue
    m_product = re.search(r'<product>([^<]+)</product>', part)
    m_prod_qty = re.search(r'<product_quantity>(\d+)</product_quantity>', part)
    m_skill = re.search(r'<combineskill>([^<]+)</combineskill>', part)
    m_skillpoint = re.search(r'<required_skillpoint>(\d+)</required_skillpoint>', part)
    m_race = re.search(r'<qualification_race>([^<]+)</qualification_race>', part)
    # components
    comps=[]
    for data in re.findall(r'<data>(.*?)</data>', part, re.DOTALL):
        # component quantities
        # component1, component2 etc
        for i in range(1,7):
            m_comp = re.search(rf'<component{i}>([^<]+)</component{i}>', data)
            m_qty = re.search(rf'<compo{i}_quantity>(\d+)</compo{i}_quantity>', data)
            if m_comp and m_qty:
                cname = m_comp.group(1)
                cqty = int(m_qty.group(1))
                cid = mapping.get(cname)
                if cid:
                    comps.append((cid, cqty, cname))
                else:
                    #print(f"Missing mapping for {cname}")
                    pass
    if not m_product:
        continue
    prod_name = m_product.group(1)
    prod_id = mapping.get(prod_name)
    if not prod_id:
        #print(f"Missing product mapping {prod_name} for id {rid}")
        continue
    prod_qty = int(m_prod_qty.group(1)) if m_prod_qty else 1
    skill_name = m_skill.group(1) if m_skill else 'convert'
    skill_id = skill_map.get(skill_name, 40009)
    skillpoint = int(m_skillpoint.group(1)) if m_skillpoint else 1
    race = m_race.group(1) if m_race else 'all'
    race_out = 'PC_ALL' if race=='all' else race.upper()
    recipes.append((rid, prod_id, prod_qty, skill_id, skillpoint, race_out, comps, prod_name))

print(f"Found {len(recipes)} Aphsaranta recipes")
for r in recipes[:10]:
    print(r)

# generate xml
out_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/recipe/recipe_templates_84_APHSAR.xml"
lines=['<?xml version="1.0" encoding="UTF-8"?>','<recipe_templates>']
for rid, prod_id, prod_qty, skill_id, skillpoint, race_out, comps, prod_name in recipes:
    lines.append(f'    <recipe_template id="{rid}" nameid="0" skillid="{skill_id}" race="PC_ALL" skillpoint="{skillpoint}" dp="0" productid="{prod_id}" quantity="{prod_qty}">')
    for cid, cqty, cname in comps:
        lines.append(f'        <component quantity="{cqty}" itemid="{cid}"/>')
    lines.append(f'    </recipe_template>')
lines.append('</recipe_templates>')
out_path.write_text("\n".join(lines), encoding='utf-8')
print(f"Wrote {len(recipes)} to {out_path}")
