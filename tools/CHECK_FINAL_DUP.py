#!/usr/bin/env python3
import re, pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/400080000_Aphsaranta_84_FINAL.xml"
txt = p.read_text(errors='ignore')
from collections import Counter
ids = re.findall(r'<npc_drop npc_id="(\d+)"', txt)
c = Counter(ids)
dups = {k:v for k,v in c.items() if v>1}
print(f"Total ids {len(ids)}, unique {len(set(ids))}, dups inside file {len(dups)}")
for k,v in list(dups.items())[:10]:
    print(k, v)
