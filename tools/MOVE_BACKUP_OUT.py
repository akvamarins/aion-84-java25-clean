#!/usr/bin/env python3
import pathlib, shutil
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/backup"
DEST = pathlib.Path.home() / "Documents/Aion8.4-Clean/backups/npc_drops_84_backup"
DEST.mkdir(parents=True, exist_ok=True)
for f in BASE.glob("*"):
    shutil.move(str(f), str(DEST / f.name))
print(f"Moved {len(list(DEST.glob('*')))} files to {DEST}")
# remove empty backup folder
try:
    BASE.rmdir()
    print("Removed empty backup folder")
except:
    pass
# check remaining files in npc_drops
for f in (BASE.parent).glob("*.xml"):
    print(f.name, f.stat().st_size//1024, "KB")
