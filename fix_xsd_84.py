#!/usr/bin/env python3
"""
Fix XSD for Aion 8.4 - adds LIVEMONSTER, BOSS, COLLECTION_*, etc.
"""
import re, os, sys

base = "/Users/viktorszvirblis/Documents/Aion8.4-Clean/AL-Game/data/static_data"
xsd_path = os.path.join(base, "global_types.xsd")

print(f"Reading {xsd_path} ...")
with open(xsd_path, 'r', encoding='utf-8', errors='ignore') as f:
    content = f.read()

# Find Race enum
# Pattern: <xs:simpleType name="Race"> ... </xs:simpleType>
race_pattern = re.compile(r'<xs:simpleType name="Race">.*?</xs:simpleType>', re.DOTALL)

missing_races = ["LIVEMONSTER", "COLLECTION_01", "COLLECTION_02", "COLLECTION_03", "COLLECTION_04", "F6_RAID_BOSS", "LIVEMONSTER2"]

if race_pattern.search(content):
    print("Found Race definition, patching...")
    def patch_race(match):
        block = match.group(0)
        for race in missing_races:
            if race not in block:
                # Insert before closing </xs:restriction>
                block = block.replace('</xs:restriction>', f'            <xs:enumeration value="{race}"/>\n        </xs:restriction>')
                print(f"  Added {race} to Race")
        return block
    content = race_pattern.sub(patch_race, content)
else:
    print("Race definition NOT found in global_types.xsd, searching other files...")
    # Search all XSD files
    for root, dirs, files in os.walk(base):
        for fn in files:
            if fn.endswith('.xsd'):
                fp = os.path.join(root, fn)
                try:
                    with open(fp, 'r', encoding='utf-8', errors='ignore') as fh:
                        txt = fh.read()
                    if '<xs:simpleType name="Race">' in txt:
                        print(f"Found Race in {fp}")
                except:
                    pass

# Also patch any other XSD that has Race
# Look for files containing Race enumeration
for root, dirs, files in os.walk(base):
    for fn in files:
        if not fn.endswith('.xsd'):
            continue
        fp = os.path.join(root, fn)
        try:
            with open(fp, 'r', encoding='utf-8', errors='ignore') as fh:
                txt = fh.read()
            if 'name="Race"' in txt and 'LIVEMONSTER' not in txt:
                # patch
                new_txt = txt
                for race in missing_races:
                    if race not in new_txt:
                        # try to insert after last enumeration of Race
                        new_txt = re.sub(r'(<xs:simpleType name="Race">.*?<xs:enumeration value="[^"]+"\/>)(.*?</xs:restriction>)',
                                         lambda m: m.group(1) + f'\n            <xs:enumeration value="{race}"/>' + m.group(2),
                                         new_txt, count=1, flags=re.DOTALL)
                if new_txt != txt:
                    with open(fp, 'w', encoding='utf-8') as out:
                        out.write(new_txt)
                    print(f"Patched {fp}")
        except Exception as e:
            print(f"Error {fp}: {e}")

# Write back global_types.xsd if changed
with open(xsd_path, 'w', encoding='utf-8') as f:
    f.write(content)

print("Done. Checking if LIVEMONSTER now present:")
with open(xsd_path, 'r', encoding='utf-8', errors='ignore') as f:
    txt = f.read()
    if 'LIVEMONSTER' in txt:
        print("SUCCESS: LIVEMONSTER found in global_types.xsd")
    else:
        print("FAILED: LIVEMONSTER still not found, Race may be defined elsewhere")

# Also ensure NpcRank has BOSS in all XSDs (we already fixed npcs.xsd)
for root, dirs, files in os.walk(base):
    for fn in files:
        if fn.endswith('.xsd'):
            fp = os.path.join(root, fn)
            try:
                with open(fp, 'r', encoding='utf-8', errors='ignore') as fh:
                    txt = fh.read()
                if 'name="NpcRank"' in txt and '<xs:enumeration value="BOSS"/>' not in txt:
                    txt = txt.replace('<xs:enumeration value="MASTER"/>', '<xs:enumeration value="MASTER"/>\n            <xs:enumeration value="BOSS"/>')
                    with open(fp, 'w', encoding='utf-8') as out:
                        out.write(txt)
                    print(f"Patched NpcRank BOSS in {fp}")
            except:
                pass

print("All XSD patches completed.")
