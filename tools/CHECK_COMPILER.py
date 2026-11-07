#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/pom.xml"
txt = p.read_text(errors='ignore')
# find compiler plugin section
import re
m = re.search(r'<artifactId>maven-compiler-plugin</artifactId>.*?</plugin>', txt, re.DOTALL)
if m:
    print(m.group(0)[:2000])
else:
    print("No compiler plugin found")
    # search for properties
    for line in txt.splitlines():
        if "compiler" in line.lower() or "source" in line.lower() or "target" in line.lower():
            print(line.strip())
