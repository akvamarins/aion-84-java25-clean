#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/config/main/drop.properties"
txt = BASE.read_text(errors='ignore')
# add new maps to noreduction
new_maps = "400080000,800150000,800200000,800090000,800100000,800110000,800120000,800130000,302430000,302550000,302610000,302620000,302760000,302761000"
if "400080000" not in txt:
    txt = txt.replace("320130000", f"320130000,{new_maps}")
    BASE.write_text(txt, encoding='utf-8')
    print(f"Added {new_maps}")
else:
    print("Already has")
print(txt)
