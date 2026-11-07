#!/usr/bin/env python3
import pathlib, re
from collections import Counter
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
for f in BASE.glob("akachou*.xml"):
    txt = f.read_text(errors='ignore')
    ids = re.findall(r'<npc_drop npc_id="(\d+)"', txt)
    c = Counter(ids)
    dups = {k:v for k,v in c.items() if v>1}
    print(f"{f.name}: total {len(ids)}, unique {len(set(ids))}, internal dups {len(dups)}")
    if dups:
        print(list(dups.items())[:5])
