#!/usr/bin/env python3
import pathlib
# Patch gatherable_templates.xsd - add count attribute to Material
xsd_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/gatherables/gatherable_templates.xsd"
txt = xsd_path.read_text(encoding='utf-8')
# Add count attribute
if 'name="count"' not in txt:
    txt = txt.replace(
        '<xs:complexType name="Material">\n        <xs:attribute name="name" type="xs:string"/>\n        <xs:attribute name="itemid" type="xs:int"/>\n        <xs:attribute name="nameid" type="xs:int"/>\n        <xs:attribute name="rate" type="xs:int"/>\n    </xs:complexType>',
        '<xs:complexType name="Material">\n        <xs:attribute name="name" type="xs:string"/>\n        <xs:attribute name="itemid" type="xs:int"/>\n        <xs:attribute name="nameid" type="xs:int"/>\n        <xs:attribute name="rate" type="xs:int"/>\n        <xs:attribute name="count" type="xs:int"/>\n    </xs:complexType>'
    )
    xsd_path.write_text(txt, encoding='utf-8')
    print("Patched gatherable_templates.xsd with count")

# Patch instance_cooltimes.xsd - add missing attributes
xsd_path2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instance_cooltimes/instance_cooltimes.xsd"
txt2 = xsd_path2.read_text(encoding='utf-8')
# Add attributes to InstanceCooltime complexType
if 'entCoolTime' not in txt2:
    txt2 = txt2.replace(
        '        <xs:attribute name="id" type="xs:int" use="required"/>\n        <xs:attribute name="worldId" type="xs:int" use="required"/>\n        <xs:attribute name="race" type="Race" use="required"/>',
        '        <xs:attribute name="id" type="xs:int" use="required"/>\n        <xs:attribute name="worldId" type="xs:int" use="required"/>\n        <xs:attribute name="race" type="Race" use="required"/>\n        <xs:attribute name="entCoolTime" type="xs:int" use="optional"/>\n        <xs:attribute name="canEnterMentor" type="xs:boolean" use="optional"/>\n        <xs:attribute name="maxEnterCount" type="xs:int" use="optional"/>\n        <xs:attribute name="entDp" type="xs:int" use="optional"/>\n        <xs:attribute name="delayHours" type="xs:int" use="optional"/>'
    )
    xsd_path2.write_text(txt2, encoding='utf-8')
    print("Patched instance_cooltimes.xsd with new attrs")
