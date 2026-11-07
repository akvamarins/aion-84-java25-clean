#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Items/client_setitem.xml"
SERVER = BASE / "AL-Game/data/static_data/item_sets/item_sets.xml"

def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')

ctxt = read_utf16(CLIENT)
sids = re.findall(r'<item_set id="(\d+)"', SERVER.read_text(encoding='utf-8', errors='ignore'))
print(f"Server sets: {len(sids)}")

cids = re.findall(r'<id>(\d+)</id>', ctxt)
print(f"Client set ids count: {len(cids)} unique {len(set(cids))}")

# find new
server_set = set(sids)
client_set = set(cids)
missing = sorted(set(client_set) - server_set, key=int)
print(f"Missing in server: {len(missing)} sample {missing[:30]}")

# show one missing set
for q in missing[:5]:
    idx = ctxt.find(f'<id>{q}</id>')
    print(ctxt[idx-100:idx+800][:1000])
