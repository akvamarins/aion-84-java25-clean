#!/usr/bin/env python3
import pathlib, re
# search java source for duplicate message
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/src/**/Drop*.java"):
    txt = p.read_text(errors='ignore')
    if "duplicate" in txt.lower():
        print(p)
        for line in txt.splitlines():
            if "duplicate" in line.lower():
                print(line[:500])

for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/src/**/*.java"):
    if p.stat().st_size < 200000:
        try:
            txt = p.read_text(errors='ignore')
            if "Drop NPC duplicate List ID" in txt:
                print(f"Found in {p}")
                print(txt[txt.find("duplicate")-200:txt.find("duplicate")+500])
        except:
            pass
