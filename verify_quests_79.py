#!/usr/bin/env python3
"""
Verify quest_data.xml after 7.9 retail fix from aioncodex
Checks: counts, drops, rewards, handlers, duplicates
"""
import re, pathlib, os, json
home = pathlib.Path.home()
quest_path = home / "Documents/Aion780-Clean/AL-Game/data/static_data/quest_data/quest_data.xml"
if not quest_path.exists():
    for p in home.rglob("quest_data.xml"):
        if "AL-Game" in str(p):
            quest_path = p
            break
print(f"Checking: {quest_path}")

with open(quest_path, 'r', encoding='utf-8') as f:
    content = f.read()

# Parse quests
quests = re.findall(r'<quest id="(\d+)"[^>]*name="([^"]*)"[^>]*minlevel_permitted="(\d+)"[^>]*>.*?</quest>', content, re.DOTALL)
print(f"Total quests parsed: {len(quests)}")

issues = []

# Check known retail expectations for Poeta 1000-1150
retail_expect = {
    "1001": {"collect": 5, "item": "182200001", "name": "Kerubim Threat"},
    "1002": {"collect": 6, "item": "182200003", "name": "Request of the Elim"},
    "1103": {"collect": 4, "item": "182200201", "name": "Grain Thieves"},
    "1105": {"collect": 3, "item": "182200202", "name": "Snuffler Headache"},
    "1108": {"collect": 6, "item": "182203203", "name": "Uno's Ingredients"},
    "1109": {"collect": 3, "name": "Abandoned Goods"},
}

for qid, exp in retail_expect.items():
    item_pat = exp.get("item", r"\d+")
    pattern1 = r'<quest id="' + qid + r'"[^>]*>.*?<collect_item item_id="' + item_pat + r'" count="(\d+)"'
    m = re.search(pattern1, content, re.DOTALL)
    if not m:
        pattern2 = r'<quest id="' + qid + r'"[^>]*>.*?<collect_item[^>]*count="(\d+)"'
        m = re.search(pattern2, content, re.DOTALL)
    if m:
        actual = int(m.group(1))
        if actual != exp["collect"]:
            issues.append(f"Quest {qid} {exp['name']}: count {actual} != retail {exp['collect']}")
        else:
            print(f"OK {qid} {exp['name']}: {actual} == retail {exp['collect']}")
    else:
        if exp.get("collect", 0) > 0:
            if qid not in ["1104"]:
                issues.append(f"Quest {qid} {exp['name']}: no collect_item found, expected {exp['collect']}")

# Check for duplicate quest ids
ids = re.findall(r'<quest id="(\d+)"', content)
dup_ids = [x for x in set(ids) if ids.count(x) > 1]
if dup_ids:
    issues.append(f"Duplicate quest ids: {dup_ids}")
else:
    print("OK No duplicate quest ids")

# Check handlers existence for quests that need them
handlers_base = home / "Documents/Aion780-Clean/AL-Game/src/main/java/quest"
need_handlers = ["1006", "1044", "15545", "19900", "25545", "29900"]
for qid in need_handlers:
    found = False
    for p in handlers_base.rglob(f"*{qid}*.java"):
        try:
            if p.stat().st_size > 3072:
                found = True
                print(f"OK Handler for {qid} exists: {p.name} {p.stat().st_size} bytes")
                break
        except:
            pass
    if not found:
        issues.append(f"Missing or stub handler for critical quest {qid}")

# Check quest_data for empty rewards
empty_rewards = re.findall(r'<quest id="(\d+)"[^>]*>.*?<rewards[^>]*>\s*</rewards>', content, re.DOTALL)
if empty_rewards:
    print(f"WARN Quests with empty rewards: {len(empty_rewards)} (might be ok for some)")
    
print("\n=== VERIFICATION SUMMARY ===")
if issues:
    print(f"FAIL Found {len(issues)} issues:")
    for iss in issues:
        print(f"  - {iss}")
else:
    print("OK All checked quests match retail 7.9 from aioncodex.com/ru/quest/")

# Write report
report_path = home / "Documents/Aion780-Clean/terminal.log"
with open(report_path, "a", encoding="utf-8") as log:
    log.write("\n=== VERIFY REPORT ===\n")
    log.write(f"Total quests: {len(quests)}\n")
    if issues:
        for iss in issues:
            log.write(f"ISSUE: {iss}\n")
    else:
        log.write("All OK\n")
