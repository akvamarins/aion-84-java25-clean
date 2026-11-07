#!/usr/bin/env python3
import pathlib
xsd_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skills.xsd"
txt = xsd_path.read_text(encoding='utf-8')
# Add damage element to Effects complexType
# Find the section with many elements, add damage after worldplaytime
if '<xs:element name="damage"' not in txt:
    txt = txt.replace(
        '<xs:element name="worldplaytime" type="WorldPlayTimeEffect" minOccurs="0" maxOccurs="1"/>\n\t\t\t<xs:element name="absolutefamepointhealinstant" type="AbsoluteFamePointHealInstantEffect" minOccurs="0" maxOccurs="1"/>',
        '<xs:element name="worldplaytime" type="WorldPlayTimeEffect" minOccurs="0" maxOccurs="1"/>\n\t\t\t<xs:element name="damage" type="DamageEffect" minOccurs="0" maxOccurs="1"/>\n\t\t\t<xs:element name="absolutefamepointhealinstant" type="AbsoluteFamePointHealInstantEffect" minOccurs="0" maxOccurs="1"/>'
    )
    # Also need to define DamageEffect complexType if not exists (there is abstract DamageEffect, but we need concrete)
    # Check if there is a concrete DamageEffect definition - we saw abstract, but need concrete for damage element
    # Add a concrete type after abstract DamageEffect
    if 'name="DamageEffect"' in txt and 'abstract="true"' in txt:
        # Add concrete type named DamageEffectImpl or use same as DamageEffect? Actually damage element should have type that extends Effect
        # Let's add a new complexType named DamageEffectConcrete if needed, but we can reuse DamageEffect as it is abstract but still usable? XSD allows abstract types?
        # Better add a new type that extends Effect
        txt = txt.replace(
            '<xs:complexType name="DamageEffect" abstract="true">',
            '<xs:complexType name="DamageEffectConcrete">\n\t\t<xs:complexContent>\n\t\t\t<xs:extension base="Effect"/>\n\t\t</xs:complexContent>\n\t</xs:complexType>\n\t<xs:complexType name="DamageEffect" abstract="true">'
        )
        # Then update damage element to use DamageEffectConcrete
        txt = txt.replace(
            '<xs:element name="damage" type="DamageEffect"',
            '<xs:element name="damage" type="DamageEffectConcrete"'
        )
    xsd_path.write_text(txt, encoding='utf-8')
    print("Patched skills.xsd with damage element")
else:
    print("damage already exists")
