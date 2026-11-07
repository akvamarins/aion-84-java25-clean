#!/usr/bin/env python3
import pathlib
base = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data"

# 1. Check where damage comes from
import subprocess, os
print("=== SEARCH DAMAGE ===")
os.system("grep -n '<damage' ~/Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/*.xml 2>/dev/null | head")

# 2. Patch instance_cooltimes.xsd
xsd_path = base / "instance_cooltimes/instance_cooltimes.xsd"
txt = xsd_path.read_text(encoding='utf-8')
print("\n=== instance_cooltimes.xsd before ===")
print(txt[:2000])

# Add missing attributes if not exist
patches = {
    'type': '<xs:attribute name="type" type="xs:string" use="optional"/>',
    'canEnterMentee': '<xs:attribute name="canEnterMentee" type="xs:boolean" use="optional"/>',
    'canEnterMentor': '<xs:attribute name="canEnterMentor" type="xs:boolean" use="optional"/>',
}
for attr_name, attr_def in patches.items():
    if f'name="{attr_name}"' not in txt:
        # insert before </xs:complexType> of InstanceCooltime
        txt = txt.replace('</xs:complexType>', f'\t{attr_def}\n</xs:complexType>', 1)
        print(f"Added {attr_name}")

# Actually find the correct complexType - let's read properly
# Re-read file fresh and patch all missing
txt = xsd_path.read_text(encoding='utf-8')
# Find all attribute lines
import re
if 'name="type"' not in txt:
    txt = txt.replace('<xs:attribute name="entCoolTime"', '<xs:attribute name="type" type="xs:string"/>\n\t\t<xs:attribute name="entCoolTime"')
if 'canEnterMentee' not in txt:
    txt = txt.replace('<xs:attribute name="canEnterMentor"', '<xs:attribute name="canEnterMentee" type="xs:boolean" use="optional"/>\n\t\t<xs:attribute name="canEnterMentor"')
xsd_path.write_text(txt, encoding='utf-8')
print("\n=== instance_cooltimes.xsd patched ===")

# 3. Fix skills.xsd to ensure damage is actually included
skills_xsd = base / "skills/skills.xsd"
stxt = skills_xsd.read_text(encoding='utf-8')
# Check if damage element exists
if 'name="damage" type="DamageEffectConcrete"' in stxt:
    print("damage already in skills.xsd")
else:
    print("damage NOT in skills.xsd - patching")
# Ensure DamageEffectConcrete exists
if 'DamageEffectConcrete' not in stxt:
    stxt = stxt.replace('<xs:complexType name="DamageEffect" abstract="true">', '<xs:complexType name="DamageEffectConcrete">\n\t\t<xs:complexContent>\n\t\t\t<xs:extension base="Effect"/>\n\t\t</xs:complexContent>\n\t</xs:complexType>\n\t<xs:complexType name="DamageEffect" abstract="true">')
    skills_xsd.write_text(stxt, encoding='utf-8')

print("Done")
