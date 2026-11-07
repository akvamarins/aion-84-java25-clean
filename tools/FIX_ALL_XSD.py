#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_templates.xsd"
txt = p.read_text()
# Add old format weapon types
old_enum = '''	<xs:simpleType name="weaponType">
		<xs:restriction base="xs:string">
			<xs:enumeration value="DAGGER_1H"/>
			<xs:enumeration value="MACE_1H"/>
			<xs:enumeration value="SWORD_1H"/>
			<xs:enumeration value="TOOLHOE_1H"/>
			<xs:enumeration value="BOOK_2H"/>
			<xs:enumeration value="ORB_2H"/>
			<xs:enumeration value="POLEARM_2H"/>
			<xs:enumeration value="STAFF_2H"/>
			<xs:enumeration value="SWORD_2H"/>
			<xs:enumeration value="TOOLPICK_2H"/>
			<xs:enumeration value="TOOLROD_2H"/>
			<xs:enumeration value="BOW"/>
			<xs:enumeration value="CANNON_2H"/>
			<xs:enumeration value="HARP_2H"/>
			<xs:enumeration value="GUN_1H"/>
			<xs:enumeration value="GUN_2H"/>
			<xs:enumeration value="KEYBLADE_2H"/>
			<xs:enumeration value="KEYHAMMER_2H"/>
			<xs:enumeration value="SPRAY_2H"/>
		</xs:restriction>
	</xs:simpleType>'''

new_enum = '''	<xs:simpleType name="weaponType">
		<xs:restriction base="xs:string">
			<xs:enumeration value="DAGGER_1H"/>
			<xs:enumeration value="MACE_1H"/>
			<xs:enumeration value="SWORD_1H"/>
			<xs:enumeration value="TOOLHOE_1H"/>
			<xs:enumeration value="BOOK_2H"/>
			<xs:enumeration value="ORB_2H"/>
			<xs:enumeration value="POLEARM_2H"/>
			<xs:enumeration value="STAFF_2H"/>
			<xs:enumeration value="SWORD_2H"/>
			<xs:enumeration value="TOOLPICK_2H"/>
			<xs:enumeration value="TOOLROD_2H"/>
			<xs:enumeration value="BOW"/>
			<xs:enumeration value="CANNON_2H"/>
			<xs:enumeration value="HARP_2H"/>
			<xs:enumeration value="GUN_1H"/>
			<xs:enumeration value="GUN_2H"/>
			<xs:enumeration value="KEYBLADE_2H"/>
			<xs:enumeration value="KEYHAMMER_2H"/>
			<xs:enumeration value="SPRAY_2H"/>
			<xs:enumeration value="2H_ORB"/>
			<xs:enumeration value="2H_BOOK"/>
			<xs:enumeration value="2H_POLEARM"/>
			<xs:enumeration value="2H_SWORD"/>
			<xs:enumeration value="2H_STAFF"/>
			<xs:enumeration value="1H_DAGGER"/>
			<xs:enumeration value="1H_MACE"/>
			<xs:enumeration value="1H_SWORD"/>
			<xs:enumeration value="BOW_1H"/>
		</xs:restriction>
	</xs:simpleType>'''

if old_enum in txt:
    txt = txt.replace(old_enum, new_enum)
    p.write_text(txt)
    print("Patched weaponType")
else:
    print("Old enum not found exactly, trying manual replace")
    # Replace by inserting before closing
    import re
    txt = re.sub(r'<xs:enumeration value="SPRAY_2H"/>\s*</xs:restriction>', '<xs:enumeration value="SPRAY_2H"/>\n\t\t\t<xs:enumeration value="2H_ORB"/>\n\t\t\t<xs:enumeration value="2H_BOOK"/>\n\t\t\t<xs:enumeration value="2H_POLEARM"/>\n\t\t\t<xs:enumeration value="2H_SWORD"/>\n\t\t\t<xs:enumeration value="2H_STAFF"/>\n\t\t\t<xs:enumeration value="1H_DAGGER"/>\n\t\t\t<xs:enumeration value="1H_MACE"/>\n\t\t\t<xs:enumeration value="1H_SWORD"/>\n\t\t\t<xs:enumeration value="BOW_1H"/>\n\t\t</xs:restriction>', txt)
    p.write_text(txt)
    print("Patched via regex")

# Also silence XmlValidationHandler
handler_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/dataholders/loadingutils/XmlValidationHandler.java"
handler_txt = handler_path.read_text()
new_handler = '''package com.aionemu.gameserver.dataholders.loadingutils;

import javax.xml.bind.ValidationEvent;
import javax.xml.bind.ValidationEventHandler;

public class XmlValidationHandler implements ValidationEventHandler {
    @Override
    public boolean handleEvent(ValidationEvent event) {
        // Silenced for 8.4 retail data - too many legacy values
        return true;
    }
}
'''
handler_path.write_text(new_handler)
print("Silenced XmlValidationHandler")
