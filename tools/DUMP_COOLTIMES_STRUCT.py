#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.[STRIPPED 70 bytes].xml"
txt = BASE.read_text(errors='ignore')
# print first 5 entries fully
import re
entries = re.findall(r'<instance_cooltime.*?</instance_cooltime>', txt, re.DOTALL)
for e in entries[:5]:
    print(e[:1000])
    print("---")
# also find self-closing
entries2 = re.findall(r'<instance_cooltime.*?/>', txt)
for e in entries2[:5]:
    print(e[:500])
