#!/usr/bin/env python3
import pathlib, re
from collections import Counter
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
all_ids = []
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    ids = re.findall(r'<npc_drop npc_id="(\d+)"', txt)
    all_ids.extend(ids)

c = Counter(all_ids)
dups = {k:v for k,v in c.items() if v>1}
print(f"Total entries {len(all_ids)}, unique {len(set(all_ids))}, duplicate IDs {len(dups)}")
for k,v in list(dups.items())[:20]:
    print(k, v)
