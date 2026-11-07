#!/usr/bin/env python3
import re, pathlib
home = pathlib.Path.home()
quest_path = home / "[STRIPPED 70 bytes].xml"
with open(quest_path, 'r', encoding='utf-8') as f:
    content = f.read()

quests = re.findall(r'<quest id="(\d+)"', content)
print(f"Total quests: {len(quests)}")

# Check retail
retail_expect = {
    "1001": {"collect": 5, "name": "Kerubim Threat"},
    "1002": {"collect": 6, "name": "Request of the Elim"},
    "1103": {"collect": 4, "name": "Grain Thieves"},
    "1105": {"collect": 3, "name": "Snuffler Headache"},
    "1108": {"collect": 6, "name": "Uno's Ingredients"},
    "1109": {"collect": 3, "name": "Abandoned Goods"},
}
for qid, exp in retail_expect.items():
    pattern = r'<quest id="' + qid + r'"[^>]*>.*?<collect_item[^>]*count="(\d+)"'
    m = re.search(pattern, content, re.DOTALL)
    if m:
        actual = int(m.group(1))
        status = "OK" if actual == exp["collect"] else "FAIL"
        print(f"{status} {qid} {exp['name']}: {actual} == retail {exp['collect']}")

# Check handlers in correct locations
bases = [
    home / "Documents/Aion780-Clean/AL-Game/data/scripts/system/handlers/quest",
    home / "Documents/Aion780-Clean/AL-Game/src/main/java/quest",
    home / "Documents/Aion780-Clean/AL-Game/src/com/aionemu/gameserver/questEngine/handlers",
]
need = ["1006", "1044", "15545", "19900", "25545", "29900"]
for qid in need:
    found = False
    for base in bases:
        if not base.exists():
            continue
        for p in base.rglob(f"*{qid}*.java"):
            try:
                sz = p.stat().st_size
                if sz > 3072:
                    print(f"OK Handler {qid}: {p.relative_to(home)} {sz} bytes")
                    found = True
                    break
            except:
                pass
        if found:
            break
    if not found:
        print(f"FAIL Missing handler {qid}")

print("Verification done")
