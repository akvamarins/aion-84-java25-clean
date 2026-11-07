#!/usr/bin/env python3
import pathlib, re
# check chest drops
BASE_DROP = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
chest_ids=set()
# get chest npcs
BASE_NPC = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
for f in BASE_NPC.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)"[^>]*type="CHEST"', txt):
        chest_ids.add(int(m.group(1)))

print(f"Chest NPCs total {len(chest_ids)}")

# check which have drops
drop_ids=set()
for f in BASE_DROP.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_drop npc_id="(\d+)"', txt):
        drop_ids.add(int(m.group(1)))

chest_with_drop = chest_ids & drop_ids
chest_without_drop = chest_ids - drop_ids
print(f"Chest with drop {len(chest_with_drop)}, without {len(chest_without_drop)}")
print(f"Sample without drop: {sorted(list(chest_without_drop))[:20]}")

# check for 8.4 chests: IDs around 800xxx?
# find chest ids in range 800000-850000
for nid in sorted(chest_ids):
    if 800000 <= nid <= 850000:
        print(f"8.4 chest {nid}")

# check for item enchantment config
BASE_CFG = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/config"
for p in BASE_CFG.rglob("*.properties"):
    txt = p.read_text(errors='ignore')
    if 'enchant' in txt.lower():
        print(f"\n== {p} ==")
        for line in txt.splitlines():
            if 'enchant' in line.lower():
                print(line)
