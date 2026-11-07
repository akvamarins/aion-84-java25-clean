#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if 'IDF7_Weapon' in txt or 'IDLDF8' in txt:
        parts = txt.split('<npc_client>')
        for part in parts[1:]:
            if 'IDF7_Weapon' in part or 'IDLDF8' in part:
                m_id = re.search(r'<id>(\d+)</id>', part)
                m_name = re.search(r'<name>([^<]+)</name>', part)
                m_desc = re.search(r'<desc>([^<]*)</desc>', part)
                if m_id and m_name:
                    name = m_name.group(1)
                    # look for chest-like
                    if 'Chest' in name or 'Box' in name or 'Treasure' in name or 'Reward' in name:
                        print(f"{m_id.group(1)} {name}")
