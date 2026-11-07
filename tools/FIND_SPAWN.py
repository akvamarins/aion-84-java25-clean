#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted"
for f in BASE.rglob("*.xml"):
    if "spawn" in f.name.lower():
        print(f, f.stat().st_size)
