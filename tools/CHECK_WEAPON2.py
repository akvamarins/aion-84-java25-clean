#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if '<weapon_type>' in txt:
        print(f"Found weapon_type in {f.name}")
        parts = txt.split('<client_item>')
        for part in parts[1:]:
            if '<weapon_type>' in part:
                print(part[:2000])
                break
        break
