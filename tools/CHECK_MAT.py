#!/usr/bin/env python3
import pathlib
for xsd_path in [
    pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item/item_templates.xsd",
    pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item_groups.xsd",
]:
    txt = xsd_path.read_text(errors='ignore')
    idx = txt.lower().find("material")
    if idx!=-1:
        print(f"--- {xsd_path.name} ---")
        print(txt[max(0,idx-200):idx+500])
        print()
