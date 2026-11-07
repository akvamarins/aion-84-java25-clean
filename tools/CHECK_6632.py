#!/usr/bin/env python3
import subprocess, pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
result = subprocess.run(["grep", "-c", "6632", str(BASE / "400080000_Aphsaranta_84_FINAL.xml")], capture_output=True, text=True)
print(result.stdout)
