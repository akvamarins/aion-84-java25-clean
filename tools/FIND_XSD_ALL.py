#!/usr/bin/env python3
import pathlib, os
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for p in base.rglob("skills.xsd"):
    print(p, p.stat().st_size)
    txt = p.read_text(errors='ignore')
    print("  has damage:", "name=\"damage\"" in txt, "count", txt.count("<xs:element name=\"damage\""))
    print("  has odellarecoverincrease:", "odellarecoverincrease" in txt)
    print()
for p in base.rglob("static_data.xsd"):
    print(p, p.stat().st_size)
