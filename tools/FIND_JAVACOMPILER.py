#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/src/**/*.java"):
    try:
        txt = p.read_text(errors='ignore')
        if "JavaCompiler" in txt or "getTask" in txt:
            print(f"--- {p} ---")
            for line in txt.splitlines():
                if "source" in line.lower() or "target" in line.lower() or "compiler" in line.lower():
                    if len(line)<300:
                        print(line.strip()[:300])
            print()
    except:
        pass
