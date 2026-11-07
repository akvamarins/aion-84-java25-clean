#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
for f in BASE.glob("*.xml"):
    # check first 2k for level
    try:
        d = f.read_bytes()
        txt = d.decode('utf-16') if d[:2]==b'\xff\xfe' else d.decode('utf-8', errors='ignore')
    except:
        continue
    if '<level>' in txt.lower():
        print(f.name, f.stat().st_size)
        # sample
        import re
        m = re.search(r'<level>(\d+)</level>', txt)
        if m:
            print(f"  sample level {m.group(1)}")
