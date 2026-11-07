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

print(f"Still missing {len(id_to_part)}")

new_templates=[]
for sid, p in id_to_part.items():
    m_name = re.search(r'<name>([^<]+)</name>', p)
    name = m_name.group(1) if m_name else f"Skill_{sid}"
    # generic mob skill - simple damage
    tpl = f'    <skill_template skill_id="{sid}" name="{name}" nameId="0" name_desc="{name}" lvl="1" skilltype="MAGICAL" activation="ACTIVE" cooldown="0" duration="0"><properties first_target="TARGET" first_target_range="25" target_relation="ENEMY" target_type="ONLYONE"/><effects><damage effectid="175" e="1" hoptype="SKILLLV" hopb="1000"/></effects></skill_template>'
    new_templates.append(tpl)

print(f"Generating {len(new_templates)} mob stubs")

out_path = BASE / "AL-Game/data/static_data/skills/skill_templates_84_NEW2.xml"
new_content = stxt.replace('</skill_data>', '\n'.join(new_templates) + '\n</skill_data>')
out_path.write_text(new_content, encoding='utf-8')
import shutil
shutil.copy2(out_path, SERVER)
print(f"Saved {out_path} {len(new_content)//1024//1024}MB")
new_count = len(re.findall(r'<skill_template skill_id="', new_content))
print(f"Now server has {new_count} skills, should be {len(srv_ids)+len(new_templates)}")
print(f"Client had 18074, server now {new_count}, diff {18074-new_count}")
