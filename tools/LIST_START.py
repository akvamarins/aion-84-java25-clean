#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/start*.sh"):
    print(p.name)
    print(p.read_text()[:500])
    print("---")
