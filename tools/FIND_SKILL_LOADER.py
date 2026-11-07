#!/usr/bin/env python3
import pathlib, re
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
# Find java files referencing skills.xsd
for f in base.rglob("*.java"):
    try:
        txt = f.read_text(errors='ignore')
        if "skills.xsd" in txt or "skill_data" in txt.lower() and "SkillData" in txt:
            if "xsd" in txt.lower():
                print(f)
                for line in txt.splitlines():
                    if "xsd" in line.lower() or "skill" in line.lower():
                        if "xsd" in line.lower():
                            print(" ", line.strip()[:200])
    except:
        pass
