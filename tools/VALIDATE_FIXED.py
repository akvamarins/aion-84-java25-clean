#!/usr/bin/env python3
import pathlib, xml.etree.ElementTree as ET
for p in [
    pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/recipe/recipe_templates.xml",
    pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/decomposable_items/decomposable_selectitems.xml"
]:
    try:
        ET.parse(str(p))
        print(f"{p.name} OK")
    except Exception as e:
        print(f"{p.name} BAD: {e}")
