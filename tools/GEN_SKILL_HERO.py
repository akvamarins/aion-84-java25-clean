#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
SERVER = BASE / "AL-Game/data/static_data/skills/skill_templates.xml"

# Load client parts
data = CLIENT.read_bytes()
txt = data.decode('utf-16') if data[:2]==b'\xff\xfe' or data[:2]==b'\xfe\xff' else data.decode('utf-8', errors='ignore')
# server text for copying
stxt = SERVER.read_text(encoding='utf-8', errors='ignore')
srv_ids = set(int(x) for x in re.findall(r'<skill_template skill_id="(\d+)"', stxt))

# parse missing
parts = txt.split('<skill_base_client>')
missing=[]
id_to_part={}
for p in parts[1:]:
    m_id = re.search(r'<id>(\d+)</id>', p)
    if not m_id: continue
    sid = int(m_id.group(1))
    if sid in srv_ids: continue
    id_to_part[sid]=p
    m_name = re.search(r'<name>([^<]+)</name>', p)
    name = m_name.group(1) if m_name else f"Skill_{sid}"
    missing.append(sid)

print(f"Missing {len(missing)}")

# For each missing hero skill, try find base skill without _hero suffix
# e.g., PA_DrawingPadlock_G1_hero -> base PA_DrawingPadlock_G1
def find_base_id(hero_name):
    base_name = hero_name.replace('_hero','')
    # search in server for name_desc containing base_name
    # skill_template has name_desc="..."
    pattern = re.compile(r'<skill_template skill_id="(\d+)"[^>]*name_desc="([^"]*'+re.escape(base_name)+r'[^"]*)"', re.IGNORECASE)
    m = pattern.search(stxt)
    if m:
        return int(m.group(1))
    # search client for base_name exact
    for pp in parts[1:]:
        mm = re.search(r'<name>'+re.escape(base_name)+r'</name>', pp)
        if mm:
            mid = re.search(r'<id>(\d+)</id>', pp)
            if mid:
                return int(mid.group(1))
    return None

# Generate stubs
new_templates=[]
for sid in missing:
    p = id_to_part[sid]
    m_name = re.search(r'<name>([^<]+)</name>', p)
    name = m_name.group(1) if m_name else f"Skill_{sid}"
    if '_hero' not in name and not name.startswith('P_') and 'provoke' not in name:
        # skip mob skills for now
        continue
    base_id = find_base_id(name) if '_hero' in name else None
    if base_id:
        # copy template from base_id
        m_base = re.search(rf'<skill_template skill_id="{base_id}".*?</skill_template>', stxt, re.DOTALL)
        if m_base:
            base_tpl = m_base.group(0)
            # replace skill_id and name
            new_tpl = re.sub(rf'skill_id="{base_id}"', f'skill_id="{sid}"', base_tpl)
            new_tpl = new_tpl.replace(f'name="{m_base.group(0).split("name=\"")[1].split("\"")[0] if "name=\"" in m_base.group(0) else ""}"', f'name="{name}"', 1) if 'name="' in base_tpl else new_tpl
            # ensure hero flag in name_desc
            new_tpl = new_tpl.replace(f'skill_id="{sid}"', f'skill_id="{sid}"', 1)  # keep
            new_templates.append(new_tpl)
        else:
            # fallback simple
            new_templates.append(f'    <skill_template skill_id="{sid}" name="{name}" nameId="0" name_desc="{name}" lvl="1" skilltype="MAGICAL" activation="ACTIVE" cooldown="0"><properties first_target="ME"/><effects/></skill_template>')
    else:
        if 'provoke' in name or name.startswith('P_'):
            # try generic
            new_templates.append(f'    <skill_template skill_id="{sid}" name="{name}" nameId="0" name_desc="{name}" lvl="1" skilltype="MAGICAL" activation="ACTIVE" cooldown="0"><properties first_target="ME"/><effects/></skill_template>')

print(f"Generated hero/provoke templates: {len(new_templates)}")

# Append to server file
out_path = BASE / "AL-Game/data/static_data/skills/skill_templates_84_NEW.xml"
# backup original
import shutil
shutil.copy2(SERVER, SERVER.with_suffix('.xml.bak.84'))
# create new file
new_content = stxt.replace('</skill_data>', '\n'.join(new_templates) + '\n</skill_data>')
out_path.write_text(new_content, encoding='utf-8')
print(f"Saved {out_path} size {len(new_content)//1024//1024}MB")
# also overwrite original for server to use
shutil.copy2(out_path, SERVER)
print("Copied to skill_templates.xml")
