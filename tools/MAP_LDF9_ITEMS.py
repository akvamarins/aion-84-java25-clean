#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')

# build mapping name -> id from client_items
mapping={}
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    parts = txt.split('<client_item>')
    for part in parts[1:]:
        m_id = re.search(r'<id>(\d+)</id>', part)
        m_name = re.search(r'<name>([^<]+)</name>', part)
        if m_id and m_name:
            mapping[m_name.group(1)] = int(m_id.group(1))

print(f"Mapping size {len(mapping)}")
# check ldf9 materials
for k,v in mapping.items():
    if 'LDF9' in k or 'ldf9' in k.lower():
        print(f"{k} -> {v}")

# also check for 152003 etc
for k,v in mapping.items():
    if v in [152003070,152003071,152003072,152029317,188120225]:
        print(f"Item {v} -> {k}")
