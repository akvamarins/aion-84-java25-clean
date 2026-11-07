#!/usr/bin/env python3
import pathlib, re
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/**/*.java"):
    txt = p.read_text(errors='ignore')
    if "source" in txt.lower() and "8" in txt and "JavaCompiler" in txt or "getTask" in txt:
        print(p)
        print(txt[:1000])

# Check all java files in commons for options.add
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Commons/src/**/*.java"):
    txt = p.read_text(errors='ignore')
    if 'options.add' in txt:
        print(f"--- {p.name} ---")
        for line in txt.splitlines():
            if 'options' in line:
                print(line.strip()[:300])
