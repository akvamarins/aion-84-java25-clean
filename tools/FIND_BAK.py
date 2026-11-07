#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for f in BASE.glob("**/spawns/*.xml.bak*"):
    print(f)
for f in BASE.glob("**/*400080000*"):
    print(f)
