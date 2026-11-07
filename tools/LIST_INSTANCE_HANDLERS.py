#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/instance"
for p in BASE.glob("*.java"):
    print(p.name)
print("---")
for p in BASE.glob("**/*.java"):
    print(p)
