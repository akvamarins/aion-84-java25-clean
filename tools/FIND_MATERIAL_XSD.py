#!/usr/bin/env python3
import pathlib, re
xsd_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_templates.xsd"
txt = xsd_path.read_text(errors='ignore')
# Find material definition
for m in re.finditer(r'<xs:element name="material".*?</xs:complexType>', txt, re.DOTALL):
    print(m.group(0)[:2000])
    break
# Also find ComplexType for material
for m in re.finditer(r'<xs:complexType name="Material".*?</xs:complexType>', txt, re.DOTALL):
    print(m.group(0)[:2000])
    break
