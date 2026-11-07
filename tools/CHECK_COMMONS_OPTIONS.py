#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Commons/src/com/aionemu/commons/scripting/**/*.java"):
    txt = p.read_text(errors='ignore')
    print(f"--- {p.name} ---")
    for i, line in enumerate(txt.splitlines(), 1):
        if "options" in line.lower() or "source" in line.lower() or "target" in line.lower() or "release" in line.lower():
            if len(line.strip())>0 and len(line)<500:
                print(f"{i}: {line.strip()}")
    print()
