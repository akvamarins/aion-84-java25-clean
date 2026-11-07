#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
# search all npc files for 843xxx etc that might be LDF9 bind
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if 'LDF9' in txt:
        # find ids near 840000-850000
        parts = txt.split('<npc_client>')
        for part in parts[1:]:
            if 'LDF9' in part:
                m_id = re.search(r'<id>(\d+)</id>', part)
                m_name = re.search(r'<name>([^<]+)</name>', part)
                if m_id and m_name:
                    nid=int(m_id.group(1))
                    if 830000 <= nid <= 860000:
                        print(f"{nid} {m_name.group(1)}")
