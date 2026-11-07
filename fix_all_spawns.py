#!/usr/bin/env python3
import pathlib, re

base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for xsd_path in base.rglob("spawns.xsd"):
    try:
        text = xsd_path.read_text(encoding='utf-8', errors='ignore')
        # Fix SpawnsData2 to allow choice
        new_def = '''    <xs:complexType name="SpawnsData2">
        <xs:sequence>
            <xs:element ref="import" minOccurs="0" maxOccurs="unbounded"/>
            <xs:choice minOccurs="0" maxOccurs="unbounded">
                <xs:element name="spawn_map" type="SpawnMap"/>
                <xs:element name="spawn" type="Spawn"/>
            </xs:choice>
        </xs:sequence>
    </xs:complexType>'''
        text = re.sub(r'<xs:complexType name="SpawnsData2">.*?</xs:complexType>', new_def, text, flags=re.DOTALL)
        # Fix static int->string
        text = text.replace('name="static" type="xs:int"', 'name="static" type="xs:string"')
        # Fix AiTemplate mixed
        text = text.replace(
            '<xs:complexType name="AiTemplate">\n        <xs:anyAttribute processContents="skip"/>\n    </xs:complexType>',
            '''<xs:complexType name="AiTemplate" mixed="true">
        <xs:sequence minOccurs="0" maxOccurs="unbounded">
            <xs:any processContents="skip" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>'''
        )
        # Also fix Spawn attributes x,y,z,h,map,static if missing
        if 'name="x" type="xs:float"' not in text or 'Spawn" has no x' in text:
            # Ensure Spawn complexType has x,y,z,h,map,static
            if 'name="x" type="xs:float" use="optional"/>' not in text:
                # Add attributes to Spawn type - check if already has
                if '<xs:complexType name="Spawn">' in text:
                    # Replace Spawn complexType with fixed version that includes x,y,z,h,map,static
                    old_spawn_pattern = r'<xs:complexType name="Spawn">.*?</xs:complexType>'
                    # We'll just ensure attributes exist by inserting if not present
                    # For simplicity, if Spawn doesn't have x attribute, we add
                    if 'xs:complexType name="Spawn"' in text and 'name="x"' not in text.split('xs:complexType name="Spawn"')[1].split('</xs:complexType>')[0]:
                        # Insert attributes before anyAttribute
                        text = text.replace(
                            '<xs:anyAttribute processContents="skip"/>\n    </xs:complexType>\n    <xs:complexType name="SpawnSpotTemplate">',
                            '''<xs:attribute name="x" type="xs:float" use="optional"/>
        <xs:attribute name="y" type="xs:float" use="optional"/>
        <xs:attribute name="z" type="xs:float" use="optional"/>
        <xs:attribute name="h" type="HeadingType" use="optional"/>
        <xs:attribute name="map" type="xs:int" use="optional"/>
        <xs:attribute name="static" type="xs:string" use="optional"/>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>
    <xs:complexType name="SpawnSpotTemplate">'''
                        )
        xsd_path.write_text(text, encoding='utf-8')
        print(f"Fixed {xsd_path}")
    except Exception as e:
        print(f"Error {xsd_path}: {e}")

print("All spawns.xsd fixed")
