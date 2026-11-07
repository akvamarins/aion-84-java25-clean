#!/usr/bin/env python3
import pathlib, re
from pathlib import Path
root = Path.home() / "Documents/Aion8.4-Clean"

# 1. Fix NpcTemplateType.java
java_type = root / "AL-Game/src/com/aionemu/gameserver/model/templates/npc/NpcTemplateType.java"
current = java_type.read_text()
print("Current NpcTemplateType.java:")
print(current)

# Collect all types from XMLs
def collect_types():
    vals=set()
    for f in (root / "AL-Game/data").rglob("*.xml"):
        try:
            txt = f.read_text(errors='ignore')
            for m in re.finditer(r'<npc_template[^>]*type="([^"]+)"', txt):
                vals.add(m.group(1))
        except: pass
    return vals

all_types = collect_types()
print("\nAll types from XML:", all_types)

# New enum with all
new_enum_content = """/**
 * This file is part of Aion-Lightning <aion-lightning.org>.
 */
package com.aionemu.gameserver.model.templates.npc;

/**
 * @author ATracer - updated for 8.4 retail
 */
public enum NpcTemplateType {

\tMERCENARY,
\tGENERAL,
\tGUARD,
\tSUMMON_PET,
\tABYSS_GUARD,
\tMONSTER,
\tHOUSING,
\tFLAG,
\tRAID_MONSTER,
\tNONE,
\tCHEST,
\tSUMMONED,
\tABYSS_GUARD_DARK,
\tABYSS_GUARD_LIGHT,
\tFIELD_OBJECT,
\tMERCENARY_NPC,
\tEVENT_NPC
}
"""

# But use collected types
sorted_types = sorted(all_types)
# Ensure at least CHEST
if "CHEST" not in sorted_types:
    sorted_types.append("CHEST")
# Build final
final_types = sorted(set(list(sorted_types) + ["MERCENARY","GENERAL","GUARD","SUMMON_PET","ABYSS_GUARD","MONSTER","HOUSING","FLAG","RAID_MONSTER","NONE","CHEST"]))
enum_body = ",\n\t".join(final_types)
new_file = f"""package com.aionemu.gameserver.model.templates.npc;

public enum NpcTemplateType {{

\t{enum_body}
}}
"""
java_type.write_text(new_file)
print("\nPatched NpcTemplateType.java with", final_types)

# 2. Fix TribeClass.java - add FIELD_OBJECT
tribe_java = root / "AL-Game/src/com/aionemu/gameserver/model/TribeClass.java"
t_txt = tribe_java.read_text()
if "FIELD_OBJECT," not in t_txt and "FIELD_OBJECT" in t_txt:
    # check exact
    print("\nChecking TribeClass for plain FIELD_OBJECT")
    has_plain = bool(re.search(r'\bFIELD_OBJECT\b(?!\s*[,\)]*_|\s*\()', t_txt) or re.search(r'^\s*FIELD_OBJECT,\s*$', t_txt, re.MULTILINE))
    # Actually check if line "FIELD_OBJECT," exists
    if "\n\tFIELD_OBJECT," not in t_txt:
        print("Missing plain FIELD_OBJECT, adding")
        # Add after FIELD_OBJECT_ALL
        t_txt = t_txt.replace("FIELD_OBJECT_ALL,", "FIELD_OBJECT_ALL,\n\tFIELD_OBJECT,")
        # Also need to ensure only one FIELD_OBJECT_ALL duplicate - there are two
        # Deduplicate FIELD_OBJECT_ALL
        # Count
        # Simple: replace double occurrence
        # Write
        tribe_java.write_text(t_txt)
        print("Added FIELD_OBJECT")
    else:
        print("Already has plain FIELD_OBJECT")
else:
    # ensure FIELD_OBJECT exists
    if "\n\tFIELD_OBJECT," not in t_txt:
        # Find FIELD_OBJECT_LIGHT and insert before it
        t_txt = t_txt.replace("FIELD_OBJECT_LIGHT", "FIELD_OBJECT,\n\tFIELD_OBJECT_LIGHT")
        tribe_java.write_text(t_txt)
        print("Added FIELD_OBJECT (second method)")
    else:
        print("TribeClass already has FIELD_OBJECT")

# 3. Fix npcs.xsd deduplicate
npcs_xsd = root / "AL-Game/data/static_data/npcs/npcs.xsd"
xsd_txt = npcs_xsd.read_text()
# Extract NpcTemplateType block and rebuild cleanly
m = re.search(r'<xs:simpleType name="NpcTemplateType">.*?</xs:simpleType>', xsd_txt, flags=re.DOTALL)
if m:
    # Build clean block with all types
    clean_vals = "\n".join([f'\t\t\t<xs:enumeration value="{v}"/>' for v in final_types])
    clean_block = f'''<xs:simpleType name="NpcTemplateType">
\t\t<xs:restriction base="xs:string">
{clean_vals}
\t\t</xs:restriction>
\t</xs:simpleType>'''
    xsd_txt = xsd_txt.replace(m.group(0), clean_block)
    npcs_xsd.write_text(xsd_txt)
    print("\nCleaned npcs.xsd NpcTemplateType")

# 4. Fix global_types.xsd duplicates - keep only first occurrence
global_xsd = root / "AL-Game/data/static_data/global_types.xsd"
g_txt = global_xsd.read_text()
# Find TribeClass block
mm = re.search(r'<xs:simpleType name="TribeClass">.*?</xs:simpleType>', g_txt, flags=re.DOTALL)
if mm:
    block = mm.group(0)
    vals = re.findall(r'<xs:enumeration value="([^"]+)"', block)
    # dedup preserving order
    seen=set()
    uniq=[]
    for v in vals:
        if v not in seen:
            seen.add(v)
            uniq.append(v)
    # Ensure FIELD_OBJECT in list
    if "FIELD_OBJECT" not in uniq:
        uniq.append("FIELD_OBJECT")
        print("Added FIELD_OBJECT to global_types XSD")
    clean_vals = "\n".join([f'\t\t\t<xs:enumeration value="{v}"/>' for v in uniq])
    clean_block = f'''<xs:simpleType name="TribeClass">
\t\t<xs:restriction base="xs:string">
{clean_vals}
\t\t</xs:restriction>
\t</xs:simpleType>'''
    g_txt = g_txt.replace(block, clean_block, 1)
    global_xsd.write_text(g_txt)
    print(f"Cleaned global_types.xsd TribeClass: {len(vals)} -> {len(uniq)} unique")
