#!/usr/bin/env python3
import os, re, glob
base = "/Users/viktorszvirblis/Documents/Aion8.4-Clean/AL-Game/data/static_data"
print("=== SEARCH walker_id ===")
for path in sorted(glob.glob(base + "/**/*.xml", recursive=True)):
    try:
        with open(path, encoding="utf-8", errors="ignore") as f:
            text = f.read()
    except Exception as e:
        print(f"ERR {path}: {e}")
        continue
    if "walker_id" not in text:
        continue
    print(f"\n--- FILE: {path}  count={text.count('walker_id')}")
    for m in re.finditer(r"walker_id", text):
        s = max(0, m.start()-600)
        e = min(len(text), m.end()+300)
        ctx = text[s:e].replace("\n","\\n")
        print(f"  ...{ctx}...")
        print("  ---")
print("\n=== DONE ===")
