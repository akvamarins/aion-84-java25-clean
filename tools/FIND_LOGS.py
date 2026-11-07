#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/**/log/*.log"):
    print(p, p.stat().st_size)
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/logs/*.log"):
    print(p, p.stat().st_size)
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/log/*.log"):
    print(p, p.stat().st_size)
