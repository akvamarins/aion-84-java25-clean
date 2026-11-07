#!/usr/bin/env python3
import pathlib, re
root = pathlib.Path.home() / "Documents/Aion8.4-Clean"

# Check WeaponType java
wt_path = root / "AL-Game/src/com/aionemu/gameserver/model/templates/item/WeaponType.java"
if wt_path.exists():
    print(wt_path.read_text()[:2000])
else:
    print("WeaponType.java not found, searching")
    for f in root.rglob("WeaponType.java"):
        print(f)
        print(f.read_text()[:2000])

# Check TribeClass for duplicate FIELD_OBJECT
tribe = root / "AL-Game/src/com/aionemu/gameserver/model/TribeClass.java"
txt = tribe.read_text()
print("\nFIELD_OBJECT count:", txt.count("FIELD_OBJECT"))
# Find duplicate lines
from collections import Counter
vals = re.findall(r'^\s*([A-Z0-9_]+)(?:\(.*?)?[,;]', txt, flags=re.MULTILINE)
cnt = Counter(vals)
dups = {k:v for k,v in cnt.items() if v>1}
print("Dups:", dups)
