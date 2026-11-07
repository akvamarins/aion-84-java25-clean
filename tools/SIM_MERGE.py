#!/usr/bin/env python3
import pathlib, re
from collections import Counter
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
# Simulate XmlMerger: it merges all xml files in folder into one <npc_drops> with all <npc_drop> children
all_ids = []
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    # skip common_drop_groups which has different root
    if "<common_drop_groups" in txt:
        continue
    ids = re.findall(r'<npc_drop npc_id="(\d+)"', txt)
    all_ids.extend(ids)

c = Counter(all_ids)
dups = {k:v for k,v in c.items() if v>1}
print(f"Merged entries {len(all_ids)}, unique {len(set(all_ids))}, dups {len(dups)}")
if dups:
    for k,v in list(dups.items())[:10]:
        print(k,v)
else:
    print("No dups in merged simulation")

# Now check which IDs are reported as duplicate by server: 663194-663213 etc
# Let's see if those IDs are in our list
for test_id in ["663194","663195","663196"]:
    print(f"{test_id} count {all_ids.count(test_id)}")
