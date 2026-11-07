#!/usr/bin/env python3
import pathlib, re

client = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Skills/client_skills.xml"
print(f"Reading first 1MB of {client}")
with open(client, 'r', encoding='utf-8', errors='ignore') as f:
    chunk = f.read(1024*1024)

print(chunk[:5000])
print("\n--- Tags ---")
# Find structure
m = re.search(r'<[^>]+>', chunk)
# Try to find id pattern
for pat in [r'<id>(\d+)</id>', r'<skill_id>(\d+)</skill_id>', r'id="(\d+)"', r'skillId="(\d+)"']:
    matches = re.findall(pat, chunk)
    if matches:
        print(f"Pattern {pat} found {len(matches)} samples: {matches[:5]}")

for pat in [r'sub_type', r'subtype', r'skill_sub', r'SKILL_SUB']:
    idx = chunk.lower().find(pat.lower())
    if idx != -1:
        print(f"\nFound {pat} at {idx}:")
        print(chunk[max(0,idx-200):idx+500])

# Also check client_skill_learns
learns = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Skills/client_skill_learns.xml"
if learns.exists():
    print(f"\n--- {learns} first 2k ---")
    with open(learns, 'r', encoding='utf-8', errors='ignore') as f:
        print(f.read(2000))
