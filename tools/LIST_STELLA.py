#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/World"
files = sorted(BASE.glob("*.xml"))
for f in files:
    name = f.name.lower()
    if any(k in name for k in ["ldf8", "f7_weapon", "f8_house", "aphsar", "stella", "prometun", "beninerk"]):
        print(f.name)
print("--- all files containing ldf ---")
for f in files:
    if "ldf" in f.name.lower():
        print(f.name)
print("--- containing f7 or f8 ---")
for f in files:
    if "f7" in f.name.lower() or "f8" in f.name.lower():
        print(f.name)
