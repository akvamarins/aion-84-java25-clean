#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for p in BASE.iterdir():
    if p.is_dir():
        print(p.name)
