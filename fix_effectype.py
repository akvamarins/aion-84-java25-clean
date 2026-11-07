#!/usr/bin/env python3
import pathlib

# Fix EffectType enum - add DAMAGECONCRETE and other missing 8.4 types
effect_type_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/skillengine/effect/EffectType.java"
print(f"Reading {effect_type_path}")
text = effect_type_path.read_text(encoding='utf-8', errors='ignore')

# Check if DAMAGECONCRETE already exists
if 'DAMAGECONCRETE' in text:
    print("DAMAGECONCRETE already exists")
else:
    # Add before last entry WORLDPLAYTIME
    # Find the enum list
    # Replace WORLDPLAYTIME with WORLDPLAYTIME, DAMAGECONCRETE etc
    # Actually we need to add multiple missing types from 8.4
    # From log we saw DAMAGECONCRETE, but there might be more
    # Let's add common missing ones from 8.4 client
    
    missing_types = [
        "DAMAGECONCRETE",
        "DAMAGE",
        "HEAL",  # might already exist but check
    ]
    
    # Ensure we add DAMAGECONCRETE before closing }
    # The enum ends with WORLDPLAYTIME and then }
    # Add after WORLDPLAYTIME
    if 'WORLDPLAYTIME' in text:
        # Replace WORLDPLAYTIME with WORLDPLAYTIME,\n\tDAMAGECONCRETE
        new_text = text.replace('WORLDPLAYTIME', 'WORLDPLAYTIME,\n\tDAMAGECONCRETE')
        effect_type_path.write_text(new_text, encoding='utf-8')
        print("Added DAMAGECONCRETE to EffectType.java")
    else:
        print("Could not find WORLDPLAYTIME")

# Also fix skills.xsd - make skillsubtype optional
xsd_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skills.xsd"
print(f"\nFixing {xsd_path}")
xsd_text = xsd_path.read_text(encoding='utf-8', errors='ignore')
xsd_text = xsd_text.replace('name="skillsubtype" type="skillSubType" use="required"', 'name="skillsubtype" type="skillSubType" use="optional"')
xsd_path.write_text(xsd_text, encoding='utf-8')
print("Fixed skills.xsd skillsubtype optional")

print("\nDone. Now rebuild GS with mvn clean package")
