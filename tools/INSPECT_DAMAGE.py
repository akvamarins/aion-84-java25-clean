#!/usr/bin/env python3
import pathlib, re
base = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skill_templates.xml"
txt = base.read_text(errors='ignore')
# Find all damage contexts
matches = re.findall(r'<skill_template skill_id="(\d+)"[^>]*name="([^"]*)"[^>]*>.*?<damage[^>]*>.*?</skill_template>', txt, flags=re.DOTALL)[:10]
for mid, name in matches:
    print(mid, name)
# Also check what damage looks like
m = re.search(r'<damage[^>]*>', txt)
print("sample damage tag:", m.group(0) if m else "none")
# Check if damage appears alone or with other effects
sample = re.search(r'<skill_template[^>]*>.*?(<effects>.*?</effects>).*?</skill_template>', txt, flags=re.DOTALL)
if sample:
    eff = sample.group(1)
    if "<damage" in eff:
        print("sample effects with damage:", eff[:500])
