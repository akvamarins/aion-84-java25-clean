#!/usr/bin/env python3
import os, re

base = "/Users/viktorszvirblis/Documents/Aion8.4-Clean/AL-Game/data/static_data"

# Fix 1: skills.xsd - skillsubtype must be optional
xsd_path = os.path.join(base, "skills/skills.xsd")
print(f"Fixing {xsd_path}")
with open(xsd_path, 'r', encoding='utf-8', errors='ignore') as f:
    content = f.read()

# Make skillsubtype optional
content = content.replace('name="skillsubtype" type="skillSubType" use="required"', 'name="skillsubtype" type="skillSubType" use="optional"')
# Also check skilltype and activation etc - make them optional if missing in data
# For 8.4 many templates miss skillsubtype, so we make it optional

# Also fix effect DAMAGECONCRETE - need to allow missing effectype? Actually missing effectype for DAMAGECONCRETE is INFO, not WARN, but we should check
# The main issue is skillsubtype required

with open(xsd_path, 'w', encoding='utf-8') as f:
    f.write(content)
print("Fixed skills.xsd - skillsubtype now optional")

# Fix 2: spawns.xsd - static attribute should be boolean or string, not int
# Also ai element should allow children and text, and spawn should allow direct spawns under root
xsd_path2 = os.path.join(base, "spawns/spawns.xsd")
print(f"\nFixing {xsd_path2}")
with open(xsd_path2, 'r', encoding='utf-8', errors='ignore') as f:
    content2 = f.read()

# static attribute: change from int to boolean|string
# In our previous fix we set static as int, but data has "true" -> should be boolean or string
content2 = content2.replace('<xs:attribute name="static" type="xs:int" use="optional"/>', '<xs:attribute name="static" type="xs:string" use="optional"/>')
content2 = content2.replace('<xs:attribute name="static" type="xs:int" use="optional" default="0"/>', '<xs:attribute name="static" type="xs:string" use="optional"/>')

# AiTemplate should allow any content (mixed)
content2 = content2.replace(
    '<xs:complexType name="AiTemplate">\n        <xs:anyAttribute processContents="skip"/>\n    </xs:complexType>',
    '''<xs:complexType name="AiTemplate" mixed="true">
        <xs:sequence minOccurs="0" maxOccurs="unbounded">
            <xs:any processContents="skip" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>'''
)

# Allow spawn directly under spawns (root) as well as spawn_map
# Change SpawnsData2 to allow both spawn and spawn_map
content2 = content2.replace(
    '''    <xs:complexType name="SpawnsData2">
        <xs:sequence>
            <xs:element ref="import" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="spawn_map" type="SpawnMap" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
    </xs:complexType>''',
    '''    <xs:complexType name="SpawnsData2">
        <xs:sequence>
            <xs:element ref="import" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="spawn_map" type="SpawnMap" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="spawn" type="Spawn" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
    </xs:complexType>'''
)

with open(xsd_path2, 'w', encoding='utf-8') as f:
    f.write(content2)
print("Fixed spawns.xsd - static now string, AiTemplate mixed, spawn allowed at root")

# Fix 3: Check for any other XSD with skillsubtype required
for root, dirs, files in os.walk(base):
    for fn in files:
        if fn.endswith('.xsd'):
            fp = os.path.join(root, fn)
            try:
                with open(fp, 'r', encoding='utf-8', errors='ignore') as fh:
                    txt = fh.read()
                if 'skillsubtype' in txt and 'use="required"' in txt:
                    new_txt = txt.replace('name="skillsubtype" type="skillSubType" use="required"', 'name="skillsubtype" type="skillSubType" use="optional"')
                    if new_txt != txt:
                        with open(fp, 'w', encoding='utf-8') as out:
                            out.write(new_txt)
                        print(f"Patched skillsubtype optional in {fp}")
            except:
                pass

print("\nAll fixes done!")
