#!/usr/bin/env python3
import os
path = "/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/static_data/spawns/Npcs/710010000_Pernon.xml"
with open(path, 'r', encoding='utf-8') as f:
    content = f.read()

# Extract npc_id counts
import re
from collections import Counter
ids = re.findall(r'npc_id="(\d+)"', content)
counter = Counter(ids)
dups = {k:v for k,v in counter.items() if v>1}

print(f"Total spawn entries: {len(ids)}")
print(f"Unique: {len(counter)}")
print(f"Duplicates: {len(dups)}")

# Write results
out_path = "/Users/viktorszvirblis/Documents/Aion780-Clean/pernon_dup_report.txt"
with open(out_path, 'w', encoding='utf-8') as out:
    out.write(f"Total spawn entries: {len(ids)}\n")
    out.write(f"Unique npc_id: {len(counter)}\n")
    out.write(f"Duplicate count: {len(dups)}\n\n")
    out.write("Duplicates (npc_id: count):\n")
    for nid, cnt in sorted(dups.items(), key=lambda x: (-x[1], int(x[0]))):
        out.write(f"{nid}: {cnt}\n")
    
    out.write("\n--- Custom IDs ---\n")
    for prefix in ["900","800","830","831"]:
        out.write(f"\nPrefix {prefix}:\n")
        for nid in sorted(counter.keys()):
            if nid.startswith(prefix):
                marker = " DUP" if counter[nid]>1 else ""
                out.write(f"  {nid}: {counter[nid]}{marker}\n")
    
    out.write("\n--- Teleporter-like IDs (203xxx, 204xxx, 730xxx) duplicates ---\n")
    for nid, cnt in sorted(dups.items()):
        if nid.startswith("203") or nid.startswith("204") or nid.startswith("730"):
            out.write(f"{nid}: {cnt}\n")
    
    out.write("\n--- All IDs sorted ---\n")
    for nid in sorted(counter.keys(), key=lambda x: int(x)):
        if counter[nid]>1:
            out.write(f"{nid}: {counter[nid]}\n")

print(f"Report written to {out_path}")

# Also split into chunks for Meta AI reading
chunk_dir = "/Users/viktorszvirblis/Documents/Aion780-Clean/pernon_chunks"
os.makedirs(chunk_dir, exist_ok=True)
# Split by lines: 100 lines per chunk
lines = content.splitlines()
chunk_size = 100
for i in range(0, len(lines), chunk_size):
    chunk = lines[i:i+chunk_size]
    chunk_path = os.path.join(chunk_dir, f"chunk_{i//chunk_size:03d}.xml")
    with open(chunk_path, 'w', encoding='utf-8') as cf:
        cf.write("\n".join(chunk))

print(f"Chunks written to {chunk_dir}")
