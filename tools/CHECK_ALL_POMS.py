#!/usr/bin/env python3
import pathlib, re
for pom in [pathlib.Path.home() / "Documents/Aion8.4-Clean/pom.xml",
            pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/pom.xml",
            pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Login/pom.xml",
            pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Commons/pom.xml"]:
    if pom.exists():
        txt = pom.read_text(errors='ignore')
        m = re.search(r'<artifactId>maven-compiler-plugin</artifactId>.*?</plugin>', txt, re.DOTALL)
        if m:
            print(f"=== {pom} ===")
            print(m.group(0)[:1000])
            print()
