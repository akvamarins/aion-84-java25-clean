#!/usr/bin/env python3
import pathlib
for base_name in ["client_data", "client_data_full", "client_data_full_all"]:
    BASE = pathlib.Path.home() / f"Documents/Aion8.4-Clean/{base_name}"
    if not BASE.exists():
        continue
    print(f"== {base_name} ==")
    for p in BASE.iterdir():
        if p.is_dir():
            print(f"  dir {p.name}")
        else:
            print(f"  file {p.name} {p.stat().st_size//1024}KB")
