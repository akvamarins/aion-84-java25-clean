#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/World"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
for f in BASE.glob("*.xml"):
    try:
        txt = read_utf16(f)
        if '409276' in txt or '409277' in txt or '409278' in txt:
            print(f"Found in {f.name}")
    except:
        pass
