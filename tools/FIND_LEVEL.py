#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted"
for f in BASE.rglob("*.xml"):
    if f.stat().st_size>5_000_000:
        continue
    try:
        txt = f.read_bytes().decode('utf-16') if f.read_bytes()[:2]==b'\xff\xfe' else f.read_text(errors='ignore')
    except:
        continue
    if '<level>8' in txt and '<id>28' in txt:
        # quick check for high level mobs
        if 'Aphsar' in txt or 'LDF9' in txt:
            print(f"Found {f}")
