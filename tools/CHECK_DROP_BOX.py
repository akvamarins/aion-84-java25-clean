#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
# check if any drop has item 188057266 (Ultimate Box) - our rare drop
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if '188057266' in txt:
        print(f"Found Ultimate Box in {f.name}")
        # find npc_id
        for m in re.finditer(r'<npc_drop npc_id="(\d+)">.{0,200}188057266', txt, re.DOTALL):
            print(f"  npc {m.group(1)}")

# check chests folder for drops
CHEST_DROP = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/chests"
for f in CHEST_DROP.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if '188057266' in txt or '100002443' in txt:
        print(f"Found in chest {f.name}")

# check enchantment rates
ENCH = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/enchants"
for p in ENCH.glob("*.xml"):
    print(f"Enchant file {p.name} {p.stat().st_size//1024}KB")
    txt = p.read_text(errors='ignore')[:2000]
    print(txt[:2000])
