#!/usr/bin/env python3
import pathlib
xsd = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_templates.xsd"
txt = xsd.read_text()
# Ensure our patch is still there
if "2H_ORB" not in txt:
    print("WeaponType patch missing, re-applying")
    import re
    txt = re.sub(r'<xs:enumeration value="SPRAY_2H"/>\s*</xs:restriction>', '<xs:enumeration value="SPRAY_2H"/>\n\t\t\t<xs:enumeration value="2H_ORB"/>\n\t\t\t<xs:enumeration value="2H_BOOK"/>\n\t\t\t<xs:enumeration value="2H_POLEARM"/>\n\t\t\t<xs:enumeration value="2H_SWORD"/>\n\t\t\t<xs:enumeration value="2H_STAFF"/>\n\t\t\t<xs:enumeration value="1H_DAGGER"/>\n\t\t\t<xs:enumeration value="1H_MACE"/>\n\t\t\t<xs:enumeration value="1H_SWORD"/>\n\t\t</xs:restriction>', txt)
    xsd.write_text(txt)
else:
    print("WeaponType patch OK")

# Check Effects.java
effects = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/skillengine/effect/Effects.java"
etxt = effects.read_text()
if "damage" not in etxt:
    print("Effects damage missing!")
else:
    print("Effects damage OK")

# Check DamageEffectConcrete
concrete = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/skillengine/effect/DamageEffectConcrete.java"
print("DamageEffectConcrete exists:", concrete.exists())
print(concrete.read_text()[:500])
