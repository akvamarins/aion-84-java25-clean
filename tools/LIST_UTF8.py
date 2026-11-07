#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_utf8"
for p in BASE.iterdir():
    print(p.name, "dir" if p.is_dir() else f"{p.stat().st_size}")
