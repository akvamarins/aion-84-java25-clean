#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/src/**/Instance*.java"):
    print(p)
