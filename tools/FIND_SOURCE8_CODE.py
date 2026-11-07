#!/usr/bin/env python3
import pathlib, re
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/src/**/*.java"):
    try:
        txt = p.read_text(errors='ignore')
        if 'source' in txt.lower() and '"8"' in txt or "'8'" in txt or "1.8" in txt:
            # check for compiler options
            if "SOURCE" in txt or "source" in txt.lower():
                for line in txt.splitlines():
                    if "8" in line and ("source" in line.lower() or "1.8" in line):
                        if len(line)<200:
                            print(f"{p.name}: {line.strip()}")
    except:
        pass

# More specific search
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/src/**/Script*.java"):
    txt = p.read_text(errors='ignore')
    if "8" in txt:
        print(f"--- {p} ---")
        for line in txt.splitlines():
            if "8" in line and ("source" in line.lower() or "target" in line.lower() or "VERSION" in line):
                print(line.strip()[:200])
