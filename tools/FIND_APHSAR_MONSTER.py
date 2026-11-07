#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
# search in all npc files for apsaranta
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if 'aphsar' in txt.lower():
        print(f"Found apsaranta in {f.name}")
        parts = txt.split('<npc_client>')
        for part in parts[1:]:
            if 'aphsar' in part.lower():
                m_id = re.search(r'<id>(\d+)</id>', part)
                m_name = re.search(r'<name>([^<]+)</name>', part)
                if m_id and m_name:
                    print(f"  {m_id.group(1)} - {m_name.group(1)}")
                if len([p for p in parts if 'aphsar' in p.lower()])>20:
                    break
