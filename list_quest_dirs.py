#!/usr/bin/env python3
import pathlib
base = pathlib.Path("[STRIPPED 89 bytes]")
for p in base.rglob("*abyss*"):
    print(p)
# List abyss_entry if exists
for p in base.rglob("*1044*"):
    print("found 1044:", p)
# List quest handlers directory structure
qdir = pathlib.Path("[STRIPPED 89 bytes]")
for sub in qdir.iterdir():
    print(sub.name)
