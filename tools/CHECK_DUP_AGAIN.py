#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
from collections import defaultdict
id_to_files = defaultdict(list)
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_drop npc_id="(\d+)"', txt):
        id_to_files[m.group(1)].append(f.name)

dups = {k:v for k,v in id_to_files.items() if len(v)>1}
print(f"Duplicate across files: {len(dups)}")
for k,v in list(dups.items())[:10]:
    print(k, v)

# Now check inside FINAL file for duplicate IDs (same file multiple times)
final = BASE / "400080000_Aphsaranta_84_FINAL.xml"
txt = final.read_text(errors='ignore')
ids = re.findall(r'<npc_drop npc_id="(\d+)"', txt)
from collections import Counter
c = Counter(ids)
dups2 = {k:v for k,v in c.items() if v>1}
print(f"Duplicates inside FINAL: {len(dups2)}")
