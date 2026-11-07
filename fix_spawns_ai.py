#!/usr/bin/env python3
import os, re, glob
base = "AL-Game/data/static_data/spawns"
pattern_ai = re.compile(r"<ai\b[^>]*>.*?</ai\s*>", re.DOTALL | re.IGNORECASE)
pattern_ai_self = re.compile(r"<ai\b[^>]*/\s*>", re.IGNORECASE)

count_files = 0
count_tags = 0
for path in glob.glob(f"{base}/**/*.xml", recursive=True):
    with open(path, 'r', encoding='utf-8', errors='ignore') as f:
        txt = f.read()
    orig = txt
    # remove <ai ...>...</ai>
    txt, n1 = pattern_ai.subn('', txt)
    txt, n2 = pattern_ai_self.subn('', txt)
    n = n1+n2
    if n>0:
        count_files+=1
        count_tags+=n
        with open(path, 'w', encoding='utf-8') as out:
            out.write(txt)
        print(f"FIXED {path} : removed {n} <ai> tags")

print(f"\nDone: {count_tags} tags in {count_files} files")
print("Now delete cache: rm -rf AL-Game/cache/* and restart GS")
