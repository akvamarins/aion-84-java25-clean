#!/usr/bin/env python3
import pathlib, xml.etree.ElementTree as ET
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/decomposable_items/decomposable_selectitems.xml"
txt = BASE.read_text(errors='ignore')
# find bad token at line 59537 col 49
lines = txt.splitlines()
print(f"Total lines {len(lines)}")
if len(lines)>=59537:
    print(f"Line 59537: {lines[59536][:200]}")
    print(f"Line 59536: {lines[59535][:200]}")
    print(f"Line 59538: {lines[59537][:200]}")
try:
    ET.parse(str(BASE))
    print("OK now")
except Exception as e:
    print(f"ERROR: {e}")
    # try to find invalid char
    # check for & not escaped, < etc
    # often issue is & in name
    # fix by replacing & with &amp; inside attributes?
    import re
    # Find & not followed by amp; etc
    bad = re.findall(r'&[^;]{0,10}', txt)
    print(f"Found & patterns {bad[:20]}")
