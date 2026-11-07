#!/usr/bin/env python3
import pathlib, re
path = pathlib.Path("/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/static_data/quest_data/quest_data.xml")
text = path.read_text(encoding='utf-8')
m = re.search(r'<quest id="1044".*?</quest>', text, re.DOTALL)
if m:
    print(m.group(0)[:3000])
else:
    print("not found")
