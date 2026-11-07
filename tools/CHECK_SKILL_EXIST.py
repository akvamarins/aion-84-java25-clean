#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skill_templates.xml"
txt = BASE.read_text(errors='ignore')
for sid in [23370,23371,23372,23373,23374,22961,22954,22956,22947,22924]:
    if f'<skill_template id="{sid}"' in txt or f'id="{sid}"' in txt:
        print(f"Skill {sid} exists")
    else:
        # search
        if str(sid) in txt[:1000000]:
            print(f"Skill {sid} maybe exists")
        else:
            print(f"Skill {sid} NOT found")
