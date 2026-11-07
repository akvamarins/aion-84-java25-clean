#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/libs/*.jar"):
    if "log4j" in p.name.lower() or "logback" in p.name.lower() or "slf4j" in p.name.lower():
        print(p.name)
