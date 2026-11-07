#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
data = CLIENT.read_bytes()
txt = data.decode('utf-16') if data[:2]==b'\xff\xfe' or data[:2]==b'\xfe\xff' else data.decode('utf-8', errors='ignore')
for qid in [6406, 20877, 21006, 21014, 23043, 23174, 23175, 23176, 478, 5000]:
    idx = txt.find(f'<id>{qid}</id>')
    if idx==-1:
        print(f"{qid} not found")
        continue
    snippet = txt[idx-100:idx+1200]
    # extract name
    import re
    m = re.search(r'<name>([^<]+)</name>', snippet)
    name = m.group(1) if m else "?"
    m2 = re.search(r'<skill_group_name>([^<]+)</skill_group_name>', txt[idx:idx+2000])
    grp = m2.group(1) if m2 else "?"
    print(f"{qid}: name={name} group={grp}")
