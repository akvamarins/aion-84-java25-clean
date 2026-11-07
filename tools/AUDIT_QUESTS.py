#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/quest_data"
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    cnt = txt.count('<quest_data')
    print(f"{f.name}: {cnt} quests, size {len(txt)//1024}KB")

# check quest handlers
HANDLER_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/quest"
# Actually quest handlers are in src
SRC_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/questEngine/handlers"
if SRC_BASE.exists():
    count = len(list(SRC_BASE.rglob("*.java")))
    print(f"Quest handlers java: {count}")

# Check data/scripts quest handlers
SCRIPT_QUEST = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/quest"
if SCRIPT_QUEST.exists():
    count2 = len(list(SCRIPT_QUEST.glob("**/*.java")))
    print(f"Script quest handlers: {count2}")
    for p in list(SCRIPT_QUEST.glob("**/*.java"))[:20]:
        print(p.name)
else:
    print("No script quest folder")
    for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/**/quest*"):
        print(p)
