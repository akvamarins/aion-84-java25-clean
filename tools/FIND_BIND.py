#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data"
for p in BASE.rglob("bind*"):
    print(p)
