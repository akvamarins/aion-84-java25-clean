#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/start_*.sh"):
    txt = p.read_text(errors='ignore')
    print(f"=== {p.name} ===")
    print(txt)
    print()
