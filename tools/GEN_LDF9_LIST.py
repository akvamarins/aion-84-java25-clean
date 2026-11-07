#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')

ldf9_ids = {}
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if 'LDF9' not in txt and 'aphsar' not in txt.lower():
        continue
    parts = txt.split('<npc_client>')
    for part in parts[1:]:
        if 'LDF9' in part or 'aphsar' in part.lower():
            m_id = re.search(r'<id>(\d+)</id>', part)
            m_name = re.search(r'<name>([^<]+)</name>', part)
            if m_id and m_name:
                nid = int(m_id.group(1))
                # filter only monster-like ids 600k+ or 850k+
                if nid>=600000:
                    ldf9_ids[nid]=m_name.group(1)

print(f"Found {len(ldf9_ids)} LDF9 ids")
for nid,name in sorted(ldf9_ids.items())[:50]:
    print(nid,name)

# save to file for next step
out = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/LDF9_IDS.txt"
out.write_text("\n".join(f"{nid}|{name}" for nid,name in sorted(ldf9_ids.items())), encoding='utf-8')
