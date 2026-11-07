#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items/client_items_etc_2.xml"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
txt = read_utf16(BASE)
parts = txt.split('<client_item>')
for part in parts[1:]:
    if '<id>102220171</id>' in part:
        print(part[:4000])
        break
