#!/usr/bin/env python3
import pathlib, re

# Items - check all files in static_data/items
ITEMS_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items"
total_items=0
for f in ITEMS_BASE.glob("**/*.xml"):
    txt = f.read_text(errors='ignore')
    total_items += txt.count('<item_template')
print(f"Items: {total_items}")

# Quests
QUEST_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/quest_data"
total_quests=0
for f in QUEST_BASE.glob("**/*.xml"):
    txt = f.read_text(errors='ignore')
    total_quests += txt.count('<quest_data') + txt.count('<quest ')
print(f"Quests files: {list(QUEST_BASE.glob('**/*.xml'))}")
print(f"Quests: {total_quests}")

# Check item_templates.xml directly
ITEM_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item_templates.xml"
if ITEM_FILE.exists():
    txt = ITEM_FILE.read_text(errors='ignore')
    print(f"item_templates.xml: {txt.count('<item_template')} templates, size {len(txt)//1024//1024}MB")

# Check drops more accurately
DROP_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
drop_ids=set()
for f in DROP_BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_drop npc_id="(\d+)"', txt):
        drop_ids.add(int(m.group(1)))
print(f"Mobs with drops: {len(drop_ids)}")

# Check how many of 8.4 mobs have drops
REAL_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
real_ids=set()
for line in REAL_FILE.read_text().splitlines():
    if '|' in line:
        try:
            real_ids.add(int(line.split('|')[0]))
        except:
            pass
print(f"Real 8.4 unique IDs: {len(real_ids)}")
have_drop = real_ids & drop_ids
print(f"8.4 mobs with drops: {len(have_drop)} / {len(real_ids)} = {len(have_drop)/len(real_ids)*100:.1f}%")
print(f"Missing drops for 8.4: {len(real_ids - drop_ids)}")

# Check spawns for 8.4
SPAWN_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns"
for mid in [400080000,800150000,302430000,302550000,800090000]:
    f = SPAWN_BASE / f"{mid}.xml"
    if f.exists():
        txt = f.read_text(errors='ignore')
        cnt = txt.count('<spawn')
        # count unique npc ids
        ids = set(re.findall(r'npc_id="(\d+)"', txt))
        print(f"Map {mid}: {cnt} spawns, {len(ids)} unique NPCs")
