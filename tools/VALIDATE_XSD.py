#!/usr/bin/env python3
import pathlib, xml.etree.ElementTree as ET
from lxml import etree
base = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skills.xsd"
try:
    tree = etree.parse(str(base))
    print("XSD parses OK")
    # Check for damage element
    ns = {"xs": "http://www.w3.org/2001/XMLSchema"}
    for elem in tree.findall(".//xs:element[@name='damage']", ns):
        print("Found damage element:", etree.tostring(elem)[:500])
except Exception as e:
    print("XSD parse error:", e)
