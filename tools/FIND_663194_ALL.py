#!/usr/bin/env python3
import pathlib, re, os
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data"
cnt=0
for p in BASE.rglob("*.xml"):
    if p.stat().st_size>50_000_000:
        continue
    try:
        txt = p.read_text(errors='ignore')
        if '663194' in txt:
            print(f"{p} contains 663194")
            cnt+=1
    except:
        pass
print(f"Total {cnt}")
