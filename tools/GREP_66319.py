#!/usr/bin/env python3
import subprocess, pathlib
result = subprocess.run(["grep", "-r", "66319", str(pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/"), "--include=*.xml"], capture_output=True, text=True)
print(result.stdout[:2000])
