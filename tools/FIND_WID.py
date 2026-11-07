#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/World/WorldId.xml"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
txt = read_utf16(BASE)
# find all 8000xx and 30243 etc
for m in re.finditer(r'id="(\d+)"[^>]*>([^<]+)</data>', txt):
    wid = m.group(1)
    name = m.group(2)
    if wid.startswith('3024') or wid.startswith('80009') or wid.startswith('80010') or wid.startswith('80011') or wid.startswith('80012') or wid.startswith('80013') or 'Aphsar' in name or 'Stella' in name or 'Beninerk' in name or 'Prometun' in name or 'LDF9' in name or 'LDF8' in name:
        print(f"{wid} {name}")
