#!/usr/bin/env python3
import pathlib, re, collections
from pathlib import Path
root = Path.home() / "Documents/Aion8.4-Clean/AL-Game/data"

def extract_attr_values(pattern, files_glob):
    vals=set()
    for f in root.rglob(files_glob):
        try:
            txt = f.read_text(errors='ignore')
            for m in re.finditer(pattern, txt):
                vals.add(m.group(1))
        except: pass
    return vals

# tribe="..."
tribe_vals = extract_attr_values(r'tribe="([^"]+)"', "npcs/*.xml")
tribe_vals.update(extract_attr_values(r'tribe="([^"]+)"', "static_data/npcs/**/*.xml"))
# also from npc_templates
tribe_vals.update(extract_attr_values(r'tribe="([^"]+)"', "*.xml"))

type_vals = extract_attr_values(r'<npc_template[^>]*type="([^"]+)"', "npcs/**/*.xml")
type_vals.update(extract_attr_values(r'<npc_template[^>]*type="([^"]+)"', "static_data/npcs/**/*.xml"))

weapon_vals = extract_attr_values(r'weapon_type="([^"]+)"', "static_data/items/**/*.xml")

print("TRIBE found:", len(tribe_vals), sorted(tribe_vals)[:50])
print("TYPE found:", len(type_vals), sorted(type_vals))
print("WEAPON found:", len(weapon_vals), sorted(weapon_vals))

# Patch global_types.xsd
global_xsd = root / "static_data/global_types.xsd"
gtxt = global_xsd.read_text()
# Find existing tribe enums
existing_tribes = set(re.findall(r'<xs:enumeration value="([^"]+)"\s*/>', gtxt.split('<xs:simpleType name="TribeClass">')[1].split('</xs:simpleType>')[0]))
print(f"\nExisting tribes in XSD: {len(existing_tribes)}")
missing_tribes = tribe_vals - existing_tribes
print("Missing tribes:", missing_tribes)

# Add missing
if missing_tribes:
    insert_block = "\n".join([f'\t\t\t<xs:enumeration value="{v}"/>' for v in sorted(missing_tribes)])
    gtxt = gtxt.replace('</xs:restriction>\n\t</xs:simpleType>\n\t<xs:simpleType name="NpcType">', f'{insert_block}\n\t\t</xs:restriction>\n\t</xs:simpleType>\n\t<xs:simpleType name="NpcType">', 1) if '</xs:restriction>\n\t</xs:simpleType>\n\t<xs:simpleType name="NpcType">' in gtxt else gtxt
    # fallback: first TribeClass closing
    if missing_tribes and '<xs:enumeration value="FIELD_OBJECT"' not in gtxt:
        gtxt = re.sub(r'(<xs:simpleType name="TribeClass">.*?</xs:restriction>)', lambda m: m.group(1).replace('</xs:restriction>', insert_block + '\n\t\t</xs:restriction>'), gtxt, count=1, flags=re.DOTALL)
    global_xsd.write_text(gtxt)
    print("Patched global_types.xsd")

# Patch npcs.xsd for NpcTemplateType
npcs_xsd = root / "static_data/npcs/npcs.xsd"
ntxt = npcs_xsd.read_text()
existing_types = set(re.findall(r'<xs:enumeration value="([^"]+)"\s*/>', ntxt.split('NpcTemplateType')[1].split('</xs:simpleType>')[0] if 'NpcTemplateType' in ntxt else ''))
print(f"\nExisting NpcTemplateType: {existing_types}")
missing_types = type_vals - existing_types
print("Missing types:", missing_types)
if missing_types:
    # find the NpcTemplateType block
    block_match = re.search(r'(<xs:simpleType name="NpcTemplateType">.*?</xs:simpleType>)', ntxt, flags=re.DOTALL)
    if block_match:
        block = block_match.group(1)
        insert = "\n".join([f'\t\t\t<xs:enumeration value="{v}"/>' for v in sorted(missing_types)])
        new_block = block.replace('</xs:restriction>', insert + '\n\t\t</xs:restriction>')
        ntxt = ntxt.replace(block, new_block)
        npcs_xsd.write_text(ntxt)
        print("Patched npcs.xsd")

# Also patch weaponType if missing
item_xsd = root / "static_data/items/item/item_templates.xsd"
itxt = item_xsd.read_text()
existing_weapons = set(re.findall(r'<xs:simpleType name="weaponType">.*?</xs:simpleType>', itxt, flags=re.DOTALL))
# extract values
ew = set(re.findall(r'<xs:enumeration value="([^"]+)"', itxt.split('name="weaponType"')[1].split('</xs:simpleType>')[0])) if 'weaponType' in itxt else set()
missing_weapons = weapon_vals - ew
print(f"\nExisting weapons: {ew}")
print("Missing weapons:", missing_weapons)
if missing_weapons:
    insert = "\n".join([f'\t\t\t<xs:enumeration value="{v}"/>' for v in sorted(missing_weapons)])
    itxt = re.sub(r'(<xs:simpleType name="weaponType">.*?)(</xs:restriction>)', lambda m: m.group(1) + insert + '\n\t\t' + m.group(2), itxt, count=1, flags=re.DOTALL)
    item_xsd.write_text(itxt)
    print("Patched item_templates.xsd")
