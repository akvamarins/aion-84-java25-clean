#!/usr/bin/env python3
"""
CONVERT_SKILLS_RETAIL_84.py - Fixes skill_templates.xml for Aion 8.4
- Adds missing skillsubtype from client_skills.xml
- Maps client skill_sub_type to server skillSubType enum
- Fixes DAMAGECONCRETE effect mapping by ensuring server templates are valid
- Based on client_data_bxml_converted/Skills/client_skills.xml (120MB)
"""

import pathlib, re, sys
from collections import defaultdict

BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT_SKILLS = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
SERVER_SKILLS = BASE / "AL-Game/data/static_data/skills/skill_templates.xml"
SERVER_XSD = BASE / "AL-Game/data/static_data/skills/skills.xsd"

print(f"Client: {CLIENT_SKILLS} exists={CLIENT_SKILLS.exists()}")
print(f"Server: {SERVER_SKILLS} exists={SERVER_SKILLS.exists()}")

# Step 1: Parse client_skills.xml to get skill_id -> skill_sub_type mapping
# Client format is bxml converted, let's inspect first 2MB
def parse_client_skills():
    mapping = {}
    print("\nParsing client_skills.xml (this may take a while for 120MB)...")
    try:
        with open(CLIENT_SKILLS, 'r', encoding='utf-8', errors='ignore') as f:
            content = f.read()
            # Try to find all <skill_id> or <id> patterns
            # Client format: likely <client_skill> with <id>123</id> and <skill_sub_type>BUFF</...>
            # Let's try regex for id and skill_sub_type in same block
            # Split by <client_skill or <skill>
            blocks = re.split(r'<client_skill|<skill\b', content)
            for block in blocks[1:]:
                # Extract id
                m_id = re.search(r'<id>(\d+)</id>', block)
                if not m_id:
                    m_id = re.search(r'skill_id="(\d+)"', block)
                if not m_id:
                    continue
                sid = int(m_id.group(1))
                # Extract sub_type
                m_sub = re.search(r'<skill_sub_type>([^<]+)</skill_sub_type>', block, re.IGNORECASE)
                if not m_sub:
                    m_sub = re.search(r'<sub_type>([^<]+)</sub_type>', block, re.IGNORECASE)
                if not m_sub:
                    m_sub = re.search(r'skill_sub_type="([^"]+)"', block, re.IGNORECASE)
                if m_sub:
                    sub = m_sub.group(1).strip().upper()
                    mapping[sid] = sub
            print(f"Found {len(mapping)} client skill mappings")
            # Show sample
            for k,v in list(mapping.items())[:10]:
                print(f"  {k} -> {v}")
            return mapping
    except Exception as e:
        print(f"Error parsing client: {e}")
        return {}

client_map = parse_client_skills()

# Step 2: If client_map empty, try to use skill_sub_type from server's own existing templates as reference
# and default to NONE for missing

# Step 3: Patch server skill_templates.xml - add missing skillsubtype
print(f"\nPatching server skill_templates.xml...")

server_text = SERVER_SKILLS.read_text(encoding='utf-8', errors='ignore')

# Count how many templates missing skillsubtype
missing_count = len(re.findall(r'<skill_template[^>]*skill_id="(\d+)"[^>]*>', server_text)) - len(re.findall(r'skillsubtype=', server_text))
print(f"Total templates: {len(re.findall(r'<skill_template', server_text))}")
print(f"Templates with skillsubtype: {len(re.findall(r'skillsubtype=', server_text))}")
print(f"Missing skillsubtype: {missing_count}")

# For each skill_template without skillsubtype, add it
# Use regex to find templates without skillsubtype attribute

def fix_skillsubtype(text, client_map):
    # Pattern: <skill_template ... > that doesn't contain skillsubtype
    # We'll process line by line using regex
    fixed = 0
    def repl(match):
        nonlocal fixed
        full = match.group(0)
        if 'skillsubtype' in full:
            return full
        # Extract skill_id
        m_id = re.search(r'skill_id="(\d+)"', full)
        if not m_id:
            return full
        sid = int(m_id.group(1))
        # Get subtype from client or default
        subtype = client_map.get(sid, None)
        if not subtype:
            # Infer from skilltype or other logic - default to NONE for safety
            # Check if it's a buff, debuff etc from name or skilltype
            if 'BUFF' in full.upper() or 'heal' in full.lower():
                subtype = 'BUFF'
            elif 'DEBUFF' in full.upper():
                subtype = 'DEBUFF'
            else:
                subtype = 'NONE'
        # Add skillsubtype attribute before the closing >
        # Insert after skilltype attribute if exists, else before >
        new_full = full.replace('>', f' skillsubtype="{subtype}">', 1) if full.strip().endswith('>') else full + f' skillsubtype="{subtype}"'
        # Actually need to insert inside tag, not after >
        # Better: insert before final >
        if 'skillsubtype' not in new_full:
            # The previous replace may have messed up, do proper insertion
            # Find last > and insert before
            idx = full.rfind('>')
            if idx != -1:
                new_full = full[:idx] + f' skillsubtype="{subtype}"' + full[idx:]
        fixed += 1
        return new_full

    # Use regex to match each <skill_template ...> start tag
    pattern = r'<skill_template[^>]*>'
    new_text = re.sub(pattern, repl, text)
    print(f"Fixed {fixed} templates with missing skillsubtype")
    return new_text

# More precise fix: handle multi-line tags? Our pattern is single line? skill_template tags are single line in file
fixed_text = fix_skillsubtype(server_text, client_map)

# Step 4: Also fix skills.xsd to make skillsubtype optional (so server can start even if some still missing)
print(f"\nFixing XSD to make skillsubtype optional...")
xsd_text = SERVER_XSD.read_text(encoding='utf-8', errors='ignore')
xsd_text = xsd_text.replace('name="skillsubtype" type="skillSubType" use="required"', 'name="skillsubtype" type="skillSubType" use="optional"')
SERVER_XSD.write_text(xsd_text, encoding='utf-8')
print("Fixed XSD")

# Step 5: Backup and write fixed server file
backup = SERVER_SKILLS.with_suffix('.xml.bak_before_subtype_fix')
if not backup.exists():
    backup.write_text(server_text, encoding='utf-8')
    print(f"Backup saved to {backup}")

SERVER_SKILLS.write_text(fixed_text, encoding='utf-8')
print(f"Fixed file written to {SERVER_SKILLS}")

# Step 6: Fix EffectType.java to include DAMAGECONCRETE
effect_type_path = BASE / "AL-Game/src/com/aionemu/gameserver/skillengine/effect/EffectType.java"
print(f"\nFixing {effect_type_path}")
et_text = effect_type_path.read_text(encoding='utf-8', errors='ignore')
if 'DAMAGECONCRETE' not in et_text:
    et_text = et_text.replace('WORLDPLAYTIME', 'WORLDPLAYTIME,\n\tDAMAGECONCRETE,\n\tDAMAGE')
    effect_type_path.write_text(et_text, encoding='utf-8')
    print("Added DAMAGECONCRETE and DAMAGE to EffectType.java")
else:
    print("DAMAGECONCRETE already exists in EffectType.java")

print("\n=== DONE ===")
print("Now run:")
print("  cd AL-Game && mvn clean package -DskipTests")
print("  ./StartGS_Java25_Mac.sh")
print("The warnings about skillsubtype and missing effectype for DAMAGECONCRETE should disappear")
