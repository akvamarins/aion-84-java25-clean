#!/usr/bin/env python3
import pathlib, re

# count quests
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/quest_data/quest_data.xml"
txt = BASE.read_text(errors='ignore')
quest_ids = re.findall(r'<quest id="(\d+)"', txt)
print(f"Quests in quest_data.xml: {len(quest_ids)} unique {len(set(quest_ids))}")

# count handlers
HANDLER_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/quest"
handler_ids=[]
for p in HANDLER_BASE.glob("**/_*.java"):
    m = re.search(r'_(\d+)', p.name)
    if m:
        handler_ids.append(int(m.group(1)))

print(f"Quest handlers in scripts: {len(handler_ids)} unique {len(set(handler_ids))}")

# find missing quests without handlers (potential stubs)
missing = set(map(int, quest_ids)) - set(handler_ids)
print(f"Quests without handlers (potential stubs): {len(missing)}")
# show some missing that are low level
low_missing = [qid for qid in missing if qid < 10000]
print(f"Low level (<10k) missing: {len(low_missing)} examples {sorted(low_missing)[:20]}")

# high level 8.4 quests
high_quests = [int(qid) for qid in quest_ids if int(qid) >= 18000]  # 8.4 quests are high ids
print(f"High level quests (>=18000): {len(high_quests)}")
high_missing = set(high_quests) - set(handler_ids)
print(f"High level without handlers: {len(high_missing)} examples {sorted(list(high_missing))[:20]}")

# check quest_data_84_RETAIL_FINAL.xml
BASE2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/quest_data/quest_data_84_RETAIL_FINAL.xml"
txt2 = BASE2.read_text(errors='ignore')
quest_ids2 = re.findall(r'<quest id="(\d+)"', txt2)
print(f"Quests in 84_RETAIL_FINAL: {len(quest_ids2)}")

# check overlap
print(f"Difference between retail final and main: {len(set(quest_ids2) - set(quest_ids))}")
