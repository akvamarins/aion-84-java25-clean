#!/usr/bin/env python3
import pathlib, re
base = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game"
# find java files that validate spawns
for java in base.rglob("*.java"):
    txt = java.read_text(errors='ignore')
    if 'spawns' in txt.lower() and ('xsd' in txt.lower() or 'validate' in txt.lower() or 'SpawnsData' in txt):
        if 'SpawnsData' in txt or 'spawns.xsd' in txt.lower():
            print(f"{java.relative_to(base)}")
            # snippet
            for line in txt.splitlines():
                if 'spawns' in line.lower() and ('xsd' in line.lower() or 'Spawns' in line):
                    print(f"  {line.strip()}")
            print()
