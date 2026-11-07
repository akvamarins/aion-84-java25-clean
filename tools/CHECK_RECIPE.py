#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/recipe/recipe_templates.xml"
txt = BASE.read_text(errors='ignore')
# check structure
print(f"open recipe_templates {txt.count('<recipe_templates')} close {txt.count('</recipe_templates>')}")
print(f"open recipe_template {txt.count('<recipe_template')} close {txt.count('</recipe_template>')}")
# last lines
print(txt[-2000:])
# check around 97740
lines = txt.splitlines()
print(f"Total lines {len(lines)}")
if len(lines)>=97740:
    for i in range(97730,97750):
        if i < len(lines):
            print(f"{i+1}: {lines[i][:500]}")
else:
    print("File shorter than 97740 lines, but error in merged file at 97740 includes other files merged before")
    # The merger concatenates multiple files, so row 97740 in merged stream corresponds to this file's internal row?
    # Actually recipe file itself may be broken at its own line ~ something
    # Let's try parse with ET to get exact line
    import xml.etree.ElementTree as ET
    try:
        ET.parse(str(BASE))
    except Exception as e:
        print(e)
