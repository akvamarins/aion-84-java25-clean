#!/usr/bin/env python3
import pathlib
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/**/start*.sh"):
    print(p)
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/**/GameServer*"):
    print(p)
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/*.sh"):
    print(p)
