#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
from collections import defaultdict
id_to_files = defaultdict(list)
for f in BASE.glob("*.xml"):
    if "backup" in str(f):
        continue
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_drop npc_id="(\d+)"', txt):
        nid = m.group(1)
        id_to_files[nid].append(f.name)

dups = {k:v for k,v in id_to_files.items() if len(v)>1}
print(f"Total duplicate IDs across files: {len(dups)}")
for nid, files in list(dups.items())[:20]:
    print(f"{nid}: {files}")
