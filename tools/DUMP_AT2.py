#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
ats=set()
for f in BASE.glob("client_items_armor_*.xml"):
    txt = read_utf16(f)
    for m in re.finditer(r'<armor_type>([^<]+)</armor_type>', txt):
        ats.add(m.group(1))
print(ats)
