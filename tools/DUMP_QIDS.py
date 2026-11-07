#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT_Q = BASE / "client_data_bxml_converted/Quest/quest.xml"
def read_utf16(p):
    data = p.read_bytes()
    return data.decode('utf-16') if data[:2] in (b'\xff\xfe', b'\xfe\xff') else data.decode('utf-8', errors='ignore')
txt = read_utf16(CLIENT_Q)
for qid in [30950,9521,31000,34000]:
    m = re.search(rf'<quest>\s*<id>{qid}</id>(.*?)</quest>', txt, re.DOTALL)
    if m:
        print(f"\n=== {qid} ===")
        print(m.group(1)[:2000])
