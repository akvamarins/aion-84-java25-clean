#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
SERVER_ARMOR = BASE / "AL-Game/data/static_data/items/item/item_armor_templates.xml"
SERVER_ETC = BASE / "AL-Game/data/static_data/items/item/item_etc_templates.xml"
SERVER_MISC = BASE / "AL-Game/data/static_data/items/item/item_misc_templates.xml"

def count_ids(p):
    txt = p.read_text(encoding='utf-8', errors='ignore')
    ids = re.findall(r'<item_template id="(\d+)"', txt)
    return len(ids), len(set(ids))

for p in [SERVER_ARMOR, SERVER_ETC, SERVER_MISC]:
    cnt, uniq = count_ids(p)
    print(f"{p.name}: {cnt} total, {uniq} unique, size {p.stat().st_size//1024//1024}MB")

# client
import pathlib
ITEM_DIR = BASE / "client_data_bxml_converted/Items"
def read_utf16(pp):
    d=pp.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
client_ids=set()
for f in ITEM_DIR.glob("client_items_*.xml"):
    txt = read_utf16(f)
    for m in re.finditer(r'<client_item>\s*<id>(\d+)</id>', txt):
        client_ids.add(int(m.group(1)))
print(f"\nClient total unique item ids: {len(client_ids)}")
# compare
server_ids=set()
for p in [SERVER_ARMOR, SERVER_ETC, SERVER_MISC]:
    txt = p.read_text(encoding='utf-8', errors='ignore')
    for m in re.finditer(r'<item_template id="(\d+)"', txt):
        server_ids.add(int(m.group(1)))
print(f"Server total unique: {len(server_ids)}")
missing = sorted(client_ids - server_ids)
print(f"Missing in server vs client: {len(missing)} sample {missing[:20]}")
# high ids > 188000000 etc are 8.4 new
high_missing = [x for x in missing if x>150000000]
print(f"High missing >150M (8.x items): {len(high_missing)} sample {high_missing[:30]}")
