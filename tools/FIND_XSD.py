#!/usr/bin/env python3
import pathlib, re
# Find xsd for material
for xsd in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/**/*.xsd"):
    txt = xsd.read_text(errors='ignore')
    if "material" in txt.lower() and "count" in txt.lower():
        print(f"Found material in {xsd}")
        # print relevant section
        for m in re.finditer(r'<xs:element name="material".*?</xs:element>', txt, re.DOTALL):
            print(m.group(0)[:1000])
            break

# Find instance_cooltime xsd
for xsd in pathlib.Path.home().glob("Documents/Aion8.4-Clean/**/*.xsd"):
    txt = xsd.read_text(errors='ignore')
    if "instance_cooltime" in txt.lower():
        print(f"Found instance_cooltime in {xsd}")
        for m in re.finditer(r'instance_cooltime.*?</xs:complexType>', txt, re.DOTALL):
            print(m.group(0)[:2000])
            break
