#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
SERVER = BASE / "AL-Game/data/static_data/item_sets/item_sets.xml"
CLIENT = BASE / "client_data_bxml_converted/Items/client_setitem.xml"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
sids = re.findall(r'<itemset id="(\d+)"', SERVER.read_text(encoding='utf-8', errors='ignore'))
print(f"Server itemset: {len(sids)} unique {len(set(sids))} max {max(map(int,sids))}")

ctxt = read_utf16(CLIENT)
cids = re.findall(r'<id>(\d+)</id>', ctxt)
print(f"Client: {len(cids)} unique {len(set(cids))}")

# new sets in 8.4 - look for high ids
# client has ids up to? 
print(f"Client max id {max(map(int,set(cids)))}")
# server max
print(f"Server max id {max(map(int,set(sids)))}")

missing = sorted(set(cids) - set(sids), key=lambda x: int(x))
print(f"Missing {len(missing)}: {missing[:50]}")
# show high ids >500
high_missing = [x for x in missing if int(x)>500]
print(f"High missing >500: {high_missing[:50]}")
