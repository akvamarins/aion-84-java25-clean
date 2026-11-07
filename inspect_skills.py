#!/usr/bin/env python3
import pathlib, re

client = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Skills/client_skills.xml"
print(f"Reading {client} first 20MB...")
# read first chunk to understand structure
with open(client, 'r', encoding='utf-8', errors='ignore') as f:
    chunk = f.read(500000)  # 500k chars

# find first skill entry
m = re.search(r'<client_skill[^>]*>.*?</client_skill>', chunk, re.DOTALL)
if m:
    print(m.group(0)[:3000])
else:
    # try different tag
    print(chunk[:5000])

# count tags
print("\n--- Counting tags in first 500k ---")
for tag in ['skill_id','skill_type','skill_sub_type','name','effect','effecttype','DAMAGECONCRETE']:
    cnt = chunk.lower().count(tag.lower())
    print(f"{tag}: {cnt}")

# Look for DAMAGECONCRETE in client
with open(client, 'r', encoding='utf-8', errors='ignore') as f:
    # search for DAMAGECONCRETE occurrence
    pos = 0
    found = 0
    for line in f:
        if 'DAMAGECONCRETE' in line.upper() or 'damageconcrete' in line.lower():
            print(line.strip()[:1000])
            found += 1
            if found > 5:
                break
