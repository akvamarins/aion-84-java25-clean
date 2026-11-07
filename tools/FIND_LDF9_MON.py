#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if 'LDF9' in txt:
        print(f"Found LDF9 in {f.name}")
        parts = txt.split('<npc_client>')
        cnt=0
        for part in parts[1:]:
            if 'LDF9' in part:
                m_id = re.search(r'<id>(\d+)</id>', part)
                m_name = re.search(r'<name>([^<]+)</name>', part)
                if m_id and m_name:
                    print(f"  {m_id.group(1)} - {m_name.group(1)}")
                    cnt+=1
                    if cnt>30:
                        break
