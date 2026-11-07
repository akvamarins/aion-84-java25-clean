#!/usr/bin/env python3
import pathlib, re
# check chests
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
# find chest templates
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if 'type="CHEST"' in txt:
        # find some ids
        for m in re.finditer(r'<npc_template npc_id="(\d+)"[^>]*type="CHEST"[^>]*name="([^"]+)"', txt):
            print(f"{m.group(1)} {m.group(2)} in {f.name}")
            # break after few
        break

# check chests folder
CHEST_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/chests"
for p in CHEST_BASE.glob("*.xml"):
    print(f"Chest file {p.name} size {p.stat().st_size//1024}KB")
    txt = p.read_text(errors='ignore')[:2000]
    print(txt[:2000])
    print("---")

# check item enchantment
ITEMS_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items"
# find enchantment stones
for f in ITEMS_BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if '166020045' in txt:
        m = re.search(r'<item_template id="166020045".{0,500}', txt, re.DOTALL)
        if m:
            print(m.group(0)[:1000])
        break
