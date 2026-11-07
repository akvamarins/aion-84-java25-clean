#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items/item"
total=0
ids=set()
for f in BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    c = len(re.findall(r'<item_template id="', txt))
    total+=c
    for m in re.finditer(r'<item_template id="(\d+)"', txt):
        ids.add(int(m.group(1)))
    print(f"{f.name}: {c}")
print(f"TOTAL unique {len(ids)} sum {total}")
# client
BASE_CLIENT = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items"
client_total=0
for ff in BASE_CLIENT.glob("*.xml"):
    d = ff.read_bytes()
    txt = d.decode('utf-16') if d[:2]==b'\xff\xfe' else d.decode('utf-8', errors='ignore')
    client_total+= txt.count('<client_item>')
print(f"Client total {client_total}")
