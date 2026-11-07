#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/recipe/recipe_templates.xml"
txt = BASE.read_text(errors='ignore')
# Find all occurrences of <recipe_templates>
import re
for m in re.finditer(r'<recipe_templates[^>]*>', txt):
    print(f"Found at {m.start()} line {txt[:m.start()].count(chr(10))+1}: {m.group(0)}")
# We have 2 opens, 1 close. Need to remove second open if it's after first recipes
# The second open is likely at start of merged file insertion
# Let's remove all but first <recipe_templates> and keep only last </recipe_templates>
# Find first open and last close
first_open_end = txt.find('>')+1  # not correct, use regex
matches = list(re.finditer(r'<recipe_templates[^>]*>', txt))
if len(matches)>=2:
    # keep first
    second_pos = matches[1].start()
    # remove second opening tag
    txt2 = txt[:second_pos] + txt[second_pos:].replace(matches[1].group(0), '', 1)
    # Also check for <?xml inside
    txt2 = txt2.replace('<?xml version="1.0" encoding="UTF-8"?>\n', '', 1)  # remove second xml declaration if any inside
    # Actually there might be second xml declaration before second <recipe_templates>
    # Remove any <?xml after first 100 chars
    first_100 = txt2[:200]
    rest = txt2[200:]
    rest = rest.replace('<?xml version="1.0" encoding="UTF-8"?>', '')
    txt2 = first_100 + rest
    # Now ensure only one close at end
    # Count closes
    if txt2.count('</recipe_templates>')>1:
        # keep last
        # remove all closes and add one at end
        txt2 = txt2.replace('</recipe_templates>', '')
        txt2 = txt2.rstrip() + '\n</recipe_templates>\n'
    BASE.write_text(txt2, encoding='utf-8')
    print("Fixed recipe file")
    print(f"Now open {txt2.count('<recipe_templates')} close {txt2.count('</recipe_templates>')}")
else:
    print("Only one open found, need different fix")
