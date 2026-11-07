#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
SERVER = BASE / "AL-Game/data/static_data/skills/skill_templates.xml"

data = CLIENT.read_bytes()
txt = data.decode('utf-16') if data[:2]==b'\xff\xfe' or data[:2]==b'\xfe\xff' else data.decode('utf-8', errors='ignore')
stxt = SERVER.read_text(encoding='utf-8', errors='ignore')
srv_ids = set(int(x) for x in re.findall(r'<skill_template skill_id="(\d+)"', stxt))

parts = txt.split('<skill_base_client>')
id_to_part={}
for p in parts[1:]:
    m_id = re.search(r'<id>(\d+)</id>', p)
    if not m_id: continue
    sid = int(m_id.group(1))
    if sid in srv_ids: continue
    id_to_part[sid]=p

print(f"Missing {len(id_to_part)}")

def find_base_tpl(hero_name):
    base_name = hero_name.replace('_hero','')
    # find in server by name_desc containing base_name
    # escape
    for m in re.finditer(r'<skill_template skill_id="(\d+)".*?name_desc="([^"]+)"', stxt, re.DOTALL):
        nd = m.group(2)
        if base_name.lower() in nd.lower():
            full = re.search(rf'<skill_template skill_id="{m.group(1)}".*?</skill_template>', stxt, re.DOTALL)
            if full:
                return full.group(0), int(m.group(1))
    return None, None

new_templates=[]
for sid, p in id_to_part.items():
    m_name = re.search(r'<name>([^<]+)</name>', p)
    name = m_name.group(1) if m_name else f"Skill_{sid}"
    # only player skills
    if not (name.startswith('P_') or 'provoke' in name or name.startswith('PA_') or name.startswith('shiS') or name.startswith('CroS') or name.startswith('GrenS') or name.startswith('HypS') or name.startswith('WedS')):
        continue
    base_tpl, base_id = find_base_tpl(name)
    if base_tpl:
        # replace id
        new_tpl = re.sub(r'skill_id="\d+"', f'skill_id="{sid}"', base_tpl, count=1)
        # keep name readable
        new_templates.append(new_tpl)
    else:
        # generic buff
        tpl = f'    <skill_template skill_id="{sid}" name="{name}" nameId="0" name_desc="{name}" lvl="1" skilltype="MAGICAL" skillsubtype="BUFF" tslot="BUFF" activation="ACTIVE" cooldown="0" duration="0"><properties first_target="ME" first_target_range="1" target_relation="FRIEND" target_type="ONLYONE"/><effects><statup duration2="10000" effectid="175" e="1" basiclvl="1" noresist="true"><change stat="PHYSICAL_ATTACK" func="PERCENT" value="10"/></statup></effects></skill_template>'
        new_templates.append(tpl)

print(f"Generated {len(new_templates)} player skill templates")

import shutil
shutil.copy2(SERVER, SERVER.with_suffix('.xml.bak.84hero'))
out_path = BASE / "AL-Game/data/static_data/skills/skill_templates_84_NEW.xml"
new_content = stxt.replace('</skill_data>', '\n'.join(new_templates) + '\n</skill_data>')
out_path.write_text(new_content, encoding='utf-8')
shutil.copy2(out_path, SERVER)
print(f"Saved {out_path} {len(new_content)//1024//1024}MB and overwritten skill_templates.xml")
# count now
new_count = len(re.findall(r'<skill_template skill_id="', new_content))
print(f"Now server has {new_count} skills (was {len(srv_ids)})")
