#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
# search for binding
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if 'binding' in txt.lower() and ('aphsar' in txt.lower() or 'ldf9' in txt.lower()):
        print(f"Found {f.name}")
        parts = txt.split('<client_npc>')
        for part in parts[1:]:
            if 'binding' in part.lower() and ('aphsar' in part.lower() or 'ldf9' in part.lower()):
                m_id = re.search(r'<id>(\d+)</id>', part)
                m_name = re.search(r'<name>([^<]+)</name>', part)
                print(f"  {m_id.group(1) if m_id else '?'} - {m_name.group(1) if m_name else '?'}")
# also search for any binding stone in LDF9 context without apsar
print("--- searching all binding stones ---")
for f in BASE.glob("client_npcs_npc.xml"):
    txt = read_utf16(f)
    parts = txt.split('<client_npc>')
    for part in parts[1:]:
        if 'binding' in part.lower():
            m_id = re.search(r'<id>(\d+)</id>', part)
            m_name = re.search(r'<name>([^<]+)</name>', part)
            if m_id and m_name and int(m_id.group(1))>800000:
                print(f"{m_id.group(1)} - {m_name.group(1)}")
