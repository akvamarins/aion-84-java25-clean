#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/quest_data/quest_data.xml"
txt = BASE.read_text(encoding='utf-8', errors='ignore')
# найдем квест 30950
m = re.search(r'<quest id="30950".*?</quest>', txt, re.DOTALL)
if m:
    print(m.group(0)[:3000])
else:
    print("30950 not found")
# посчитаем общее
ids = re.findall(r'<quest id="(\d+)"', txt)
print(f"\nTotal quests now: {len(ids)}")
# проверим наличие дропов
drops = re.findall(r'<quest_drop', txt)
print(f"Total quest_drop entries: {len(drops)}")
# проверим новые квесты имеют дропы
new_with_drops = 0
for qid in [30950,31000,34000,9521]:
    mm = re.search(rf'<quest id="{qid}".*?</quest>', txt, re.DOTALL)
    if mm and 'quest_drop' in mm.group(0):
        new_with_drops+=1
print(f"New quests with drops (sample 4): {new_with_drops}/4")
