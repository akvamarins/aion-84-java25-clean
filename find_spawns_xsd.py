#!/usr/bin/env python3
import pathlib
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for p in base.rglob("spawns.xsd"):
    print(p)
    txt = p.read_text(errors='ignore')
    if 'choice' in txt:
        print("  -> HAS choice fix")
    else:
        print("  -> NO choice fix, old")
    # print first 500 chars of SpawnsData2
    import re
    m = re.search(r'<xs:complexType name="SpawnsData2">.*?</xs:complexType>', txt, re.DOTALL)
    if m:
        print(m.group(0)[:300].replace('\n',' ')[:200])
    print()
