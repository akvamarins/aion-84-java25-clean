#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted"
# find drop files
for f in BASE.rglob("*.xml"):
    if 'drop' in f.name.lower():
        print(f, f.stat().st_size)
