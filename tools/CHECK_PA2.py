#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
SERVER = BASE / "AL-Game/data/static_data/skills/skill_templates.xml"

# Kill heavy regex - parse streaming
def fast_parse_pa():
    data = CLIENT.read_bytes()
    txt = data.decode('utf-16') if data[:2]==b'\xff\xfe' or data[:2]==b'\xfe\xff' else data.decode('utf-8', errors='ignore')
    # split by <skill_base_client>
    parts = txt.split('<skill_base_client>')
    pa=[]
    for p in parts[1:]:
        # p contains one skill
        m_id = re.search(r'<id>(\d+)</id>', p)
        if not m_id: continue
        sid = int(m_id.group(1))
        m_name = re.search(r'<name>([^<]+)</name>', p)
        if not m_name: continue
        name = m_name.group(1)
        if name.startswith('PA_'):
            pa.append((sid,name))
    return pa

pa = fast_parse_pa()
print(f"PA skills client: {len(pa)}")
print(pa[:50])

stxt = SERVER.read_text(encoding='utf-8', errors='ignore')
srv_ids = set(int(x) for x in re.findall(r'<skill_template skill_id="(\d+)"', stxt))
pa_missing = [x for x in pa if x[0] not in srv_ids]
print(f"\nPA missing in server: {len(pa_missing)}")
print(pa_missing)
