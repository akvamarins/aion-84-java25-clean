#!/usr/bin/env python3
import pathlib
# Check for any pom with source 8
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/**/pom.xml"):
    txt = p.read_text(errors='ignore')
    if "<source>8</source>" in txt or "<source>1.8" in txt:
        print(f"Found 8 in {p}")

# Check for build files in data/scripts
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/scripts/**/*.xml"):
    if p.stat().st_size < 10000:
        txt = p.read_text(errors='ignore')
        if "source" in txt.lower() and "8" in txt:
            print(f"Found source 8 in {p}")
