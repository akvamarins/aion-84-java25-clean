#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
quals=set()
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    import re
    for m in re.finditer(r'<quality>([^<]+)</quality>', txt):
        quals.add(m.group(1))
print(quals)
