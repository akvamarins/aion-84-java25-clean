#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skill_templates.xml"
txt = p.read_text(errors='ignore')[:2000]
print(txt)
p2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skill_templates_84_NEW.xml"
txt2 = p2.read_text(errors='ignore')[:2000]
print("\n---84_NEW---\n", txt2[:2000])
