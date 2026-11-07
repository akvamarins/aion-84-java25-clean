#!/usr/bin/env python3
import pathlib, re
xsd_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skills.xsd"
txt = xsd_path.read_text(encoding='utf-8')
# Find the section with many elements like root, stun etc - it's the Effects choice
# Look for damage in xml files to see its structure
import subprocess
result = subprocess.run(["grep", "-A2", "<damage", str(pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skill_templates_84_NEW.xml")], capture_output=True, text=True)
print(result.stdout[:2000])

# Find where to add damage element
# The xsd has a list of elements, we need to add damage similar to others
# Search for a complexType that contains the choice
m = re.search(r'<xs:choice.*?</xs:choice>', txt, re.DOTALL)
if m:
    # check if damage already in choice snippet
    snippet = m.group(0)
    if "damage" in snippet.lower():
        print("damage found in choice")
    else:
        print("damage NOT in choice, length", len(snippet))
        # print first 500 chars of choice
        print(snippet[:1000])
