#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
SERVER_Q = BASE / "AL-Game/data/static_data/quest_data/quest_data.xml"
txt = SERVER_Q.read_text(encoding='utf-8', errors='ignore')
# check ids 1740, 1770, 1817, 1867, etc
for qid in [1740,1770,1817,1867,1868,1800, 1001]:
    found = f'id="{qid}"' in txt
    print(f"{qid}: {'found' if found else 'MISSING'}")
# count data_driven quests in server file - look for 1740-19000 range
ids = [int(m) for m in re.findall(r'<quest id="(\d+)"', txt)]
print(f"Total server quests: {len(ids)}, max id {max(ids)}, min {min(ids)}")
# new quests in client not in server
CLIENT_Q = BASE / "client_data_bxml_converted/Quest/quest.xml"
data = CLIENT_Q.read_bytes()
ctxt = data.decode('utf-16') if data[:2] in (b'\xff\xfe', b'\xfe\xff') else data.decode('utf-8', errors='ignore')
client_ids = [int(m) for m in re.findall(r'<id>(\d+)</id>', ctxt)]
print(f"Client quests: {len(client_ids)}, max {max(client_ids)}")
missing = sorted(set(client_ids) - set(ids))
print(f"Missing from server (first 50): {missing[:50]}")
print(f"Missing >= 18000: {[x for x in missing if x>=18000][:50]}")
