#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/World"
for f in BASE.glob("*.xml"):
    print(f.name, f.stat().st_size)
