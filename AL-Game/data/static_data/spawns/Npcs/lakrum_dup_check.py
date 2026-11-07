#!/usr/bin/env python3
import re
from collections import Counter, defaultdict

path = "/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/static_data/spawns/Npcs/800050000_Lakrum.xml"
out_path = "/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/static_data/spawns/Npcs/lakrum_duplicates_report.txt"

with open(path, 'r', encoding='utf-8', errors='ignore') as f:
    content = f.read()

pattern = re.compile(r'npc_id="(\d+)"')
matches = pattern.findall(content)
counter = Counter(matches)
duplicates = {k: v for k, v in counter.items() if v > 1}
sorted_dups = sorted(duplicates.items(), key=lambda x: (-x[1], int(x[0])))

# Detailed lines
lines = content.split('\n')
id_to_lines = defaultdict(list)
for i, line in enumerate(lines, start=1):
    m = pattern.search(line)
    if m:
        nid = m.group(1)
        if nid in duplicates:
            id_to_lines[nid].append(i)

custom_prefixes = ('900', '800', '830', '203', '204')
with open(out_path, 'w', encoding='utf-8') as out:
    out.write(f"Total spawn tags: {len(matches)}\n")
    out.write(f"Unique npc_ids: {len(counter)}\n")
    out.write(f"Duplicate count: {len(duplicates)}\n\n")
    out.write("All duplicates (npc_id: count):\n")
    for npc_id, count in sorted_dups:
        out.write(f"{npc_id}: {count}\n")
    out.write("\n--- Details for custom/teleporter patterns (900xxx, 800xxx, 830xxx, 203xxx, 204xxx) ---\n")
    for npc_id, count in sorted_dups:
        if npc_id.startswith(custom_prefixes):
            out.write(f"\nNPC {npc_id} appears {count} times at lines: {id_to_lines[npc_id]}\n")
    out.write("\n--- All custom IDs (900xxx, 800xxx, 830xxx) ---\n")
    custom_all = [nid for nid in matches if nid.startswith(('900','800','830'))]
    custom_counter = Counter(custom_all)
    for nid, cnt in sorted(custom_counter.items()):
        out.write(f"{nid}: {cnt}\n")
    out.write("\n--- All teleporter-like IDs (203xxx, 204xxx, 205xxx, 206xxx) ---\n")
    tele_all = [nid for nid in matches if nid.startswith(('203','204','205','206'))]
    tele_counter = Counter(tele_all)
    for nid, cnt in sorted(tele_counter.items()):
        dup_marker = " DUPLICATE" if cnt>1 else ""
        out.write(f"{nid}: {cnt}{dup_marker}\n")
    # Also parse spawn blocks for duplicate details
    spawn_pattern = re.compile(r'<spawn[^>]*npc_id="(\d+)"[^>]*>(.*?)</spawn>', re.DOTALL)
    out.write("\n--- Spawn block details for duplicate custom/teleporter IDs ---\n")
    for npc_id, count in sorted_dups:
        if count>1 and npc_id.startswith(custom_prefixes):
            blocks = [m for m in spawn_pattern.finditer(content) if m.group(1)==npc_id]
            out.write(f"\n=== NPC {npc_id} spawn blocks ({len(blocks)}) ===\n")
            for idx, b in enumerate(blocks, 1):
                block_text = b.group(0)
                spots = re.findall(r'<spot[^>]*>', block_text)
                out.write(f" Block {idx}: {len(spots)} spots\n")
                if spots:
                    out.write(f"  First spot: {spots[0][:200]}\n")

print(f"Report written to {out_path}")
