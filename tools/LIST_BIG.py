#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted"
for f in BASE.rglob("*.xml"):
    if f.stat().st_size>10_000_000:
        print(f.name, f.stat().st_size//1024//1024, "MB")
