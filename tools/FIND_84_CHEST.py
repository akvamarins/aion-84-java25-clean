#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
# search for chest in 8.4
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if 'Chest' in txt and ('IDF7' in txt or 'IDLDF8' in txt or 'LDF9' in txt):
        parts = txt.split('<npc_client>')
        for part in parts[1:]:
            if 'Chest' in part and ('IDF7' in part or 'IDLDF8' in part or 'LDF9' in part):
                m_id = re.search(r'<id>(\d+)</id>', part)
                m_name = re.search(r'<name>([^<]+)</name>', part)
                if m_id and m_name:
                    print(f"{m_id.group(1)} {m_name.group(1)}")
