#!/usr/bin/env python3
import pathlib, subprocess
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
# git log for spawns
import os
os.chdir(BASE)
out = subprocess.run(["git", "status", "--porcelain", "AL-Game/data/static_data/spawns/400080000.xml"], capture_output=True, text=True)
print(out.stdout)
out2 = subprocess.run(["git", "log", "--oneline", "-20", "--", "AL-Game/data/static_data/spawns/400080000.xml"], capture_output=True, text=True)
print(out2.stdout)
