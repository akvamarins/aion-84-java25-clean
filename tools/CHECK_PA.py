#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
data = CLIENT.read_bytes()
txt = data.decode('utf-16') if data[:2]==b'\xff\xfe' or data[:2]==b'\xfe\xff' else data.decode('utf-8', errors='ignore')
# all PA_ skills
pa = []
for m in re.finditer(r'<skill_base_client>.*?<id>(\d+)</id>.*?<name>(PA_[^<]+)</name>.*?</skill_base_client>', txt, re.DOTALL):
    pa.append((int(m.group(1)), m.group(2)))
print(f"PA skills client: {len(pa)}")
print(sorted(pa)[:50])
# server
SERVER = BASE / "AL-Game/data/static_data/skills/skill_templates.xml"
stxt = SERVER.read_text(encoding='utf-8', errors='ignore')
srv_ids = set(int(x) for x in re.findall(r'<skill_template skill_id="(\d+)"', stxt))
pa_missing = [x for x in pa if x[0] not in srv_ids]
print(f"\nPA missing in server: {len(pa_missing)}")
print(pa_missing[:30])
