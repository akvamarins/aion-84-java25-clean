#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/decomposable_items/decomposable_selectitems.xml"
txt = BASE.read_text(errors='ignore')
# Fix lines with single quote inside double-quoted name
# Replace ' with &apos; inside name="..."
import re
def fix_match(m):
    full = m.group(0)
    # full is name="...content..."
    # replace ' inside with &apos;
    inner = m.group(1)
    inner_fixed = inner.replace("'", "&apos;")
    return f'name="{inner_fixed}"'

# pattern name="[^"]*"
txt2 = re.sub(r'name="([^"]*)"', fix_match, txt)
# also fix for ' inside other attributes? Check id, name only have this issue
BASE.write_text(txt2, encoding='utf-8')
print("Fixed single quotes in selectitems")
# validate
import xml.etree.ElementTree as ET
try:
    ET.parse(str(BASE))
    print("Now well-formed")
except Exception as e:
    print(f"Still BAD: {e}")
