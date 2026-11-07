#!/usr/bin/env python3
import re, pathlib
quest_path = pathlib.Path("/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/static_data/quest_data/quest_data.xml")
print(f"Checking: {quest_path}")
with open(quest_path, 'r', encoding='utf-8') as f:
    content = f.read()

retail = {
    "1001": 5, "1002": 6, "1103": 4, "1105": 3, "1108": 6, "1109": 3,
    "1111": 5, "1116": 5, "1117": 3,
}
for qid, exp in retail.items():
    m = re.search(r'<quest id="' + qid + r'"[^>]*>.*?<collect_item[^>]*count="(\d+)"', content, re.DOTALL)
    if m:
        actual = int(m.group(1))
        print(f"{'OK' if actual==exp else 'FAIL'} {qid}: {actual} == retail {exp}")

# Check handlers in correct place
base = pathlib.Path("/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/scripts/system/handlers/quest")
for qid in ["1006","1044","15545","19900","25545","29900"]:
    found = False
    for p in base.rglob(f"*{qid}*.java"):
        sz = p.stat().st_size
        if sz > 3000:
            print(f"OK Handler {qid}: {p.name} {sz} bytes")
            found=True
            break
    if not found:
        print(f"FAIL Missing handler {qid}")

print("Done")
