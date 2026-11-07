#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Gather/gather_src.xml"
ITEM_DIR = BASE / "client_data_bxml_converted/Items"
SERVER = BASE / "AL-Game/data/static_data/gatherables/gatherable_templates.xml"

def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')

# item map
print("Item map...")
item_map={}
for f in ITEM_DIR.glob("client_items_*.xml"):
    txt = read_utf16(f)
    for m in re.finditer(r'<client_item>\s*<id>(\d+)</id>\s*<name>([^<]+)</name>', txt):
        item_map[m.group(2).strip().lower()] = m.group(1)
print(f"Items {len(item_map)}")

ctxt = read_utf16(CLIENT)
# parse 409276-278
for qid in [409276,409277,409278]:
    idx = ctxt.find(f'<id>{qid}</id>')
    block = ctxt[idx:idx+3000]
    print(f"\n=== {qid} ===")
    # find all material1..5
    mats=[]
    for i in range(1,6):
        mm = re.search(rf'<material{i}>([^<]+)</material{i}>.*?<material_num{i}>(\d+)</material_num{i}>.*?<normal_rate{i}>(\d+)</normal_rate{i}>', block, re.DOTALL)
        if mm:
            name = mm.group(1).strip().lower()
            cnt = mm.group(2)
            rate = mm.group(3)
            iid = item_map.get(name, "0")
            print(f"  {name} -> {iid} cnt {cnt} rate {rate}")
            mats.append((name,iid,cnt,rate))
