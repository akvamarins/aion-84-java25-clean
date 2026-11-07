#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instance_cooltimes/instance_cooltimes.xml"
txt = BASE.read_text(errors='ignore')
entries = re.findall(r'<instance_cooltime.*?</instance_cooltime>', txt, re.DOTALL)
for e in entries[:3]:
    print(e[:1000])
    print("---")
