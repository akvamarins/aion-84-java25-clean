#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs/client_npcs_npc.xml"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
txt = read_utf16(BASE)
parts = txt.split('<client_npc>')
for part in parts[1:]:
    if 'aphsaranta' in part.lower() or '400080000' in part.lower():
        m_id = re.search(r'<id>(\d+)</id>', part)
        m_name = re.search(r'<name>([^<]+)</name>', part)
        if m_id and m_name:
            print(f"{m_id.group(1)} - {m_name.group(1)}")
