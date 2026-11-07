#!/usr/bin/env python3
import pathlib

xsd_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns/spawns.xsd"
text = xsd_path.read_text(encoding='utf-8', errors='ignore')

print("Current SpawnsData2:")
import re
m = re.search(r'<xs:complexType name="SpawnsData2">.*?</xs:complexType>', text, re.DOTALL)
if m:
    print(m.group(0)[:1000])

# Fix to allow any order of spawn and spawn_map using choice
old = '''    <xs:complexType name="SpawnsData2">
        <xs:sequence>
            <xs:element ref="import" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="spawn_map" type="SpawnMap" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="spawn" type="Spawn" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
    </xs:complexType>'''

new = '''    <xs:complexType name="SpawnsData2">
        <xs:sequence>
            <xs:element ref="import" minOccurs="0" maxOccurs="unbounded"/>
            <xs:choice minOccurs="0" maxOccurs="unbounded">
                <xs:element name="spawn_map" type="SpawnMap"/>
                <xs:element name="spawn" type="Spawn"/>
            </xs:choice>
        </xs:sequence>
    </xs:complexType>'''

if old in text:
    text = text.replace(old, new)
    print("Fixed with old pattern")
else:
    # Try alternative - replace any SpawnsData2 definition with choice version
    text = re.sub(
        r'<xs:complexType name="SpawnsData2">.*?</xs:complexType>',
        new,
        text,
        flags=re.DOTALL
    )
    print("Fixed with regex")

xsd_path.write_text(text, encoding='utf-8')
print(f"Written fixed {xsd_path}")

# Also ensure static attribute is string and AiTemplate mixed (from previous fix)
# Check static
if 'name="static" type="xs:int"' in text:
    text = text.replace('name="static" type="xs:int"', 'name="static" type="xs:string"')
    xsd_path.write_text(text, encoding='utf-8')
    print("Fixed static int->string")

# Check AiTemplate
if '<xs:complexType name="AiTemplate">\n        <xs:anyAttribute' in text:
    text = text.replace(
        '<xs:complexType name="AiTemplate">\n        <xs:anyAttribute processContents="skip"/>\n    </xs:complexType>',
        '''<xs:complexType name="AiTemplate" mixed="true">
        <xs:sequence minOccurs="0" maxOccurs="unbounded">
            <xs:any processContents="skip" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>'''
    )
    xsd_path.write_text(text, encoding='utf-8')
    print("Fixed AiTemplate mixed")

print("Done - restart GS without rebuild")
