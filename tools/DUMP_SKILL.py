#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2] in (b'\xff\xfe', b'\xfe\xff') else d.decode('utf-8', errors='ignore')
txt=read_utf16(CLIENT)
# print first skill block
m=re.search(r'<skill>.*?</skill>', txt, re.DOTALL)
if m:
    print(m.group(0)[:3000])
# search painter id range
for q in [6406, 20877, 21006]:
    mm=re.search(rf'<skill>\s*<id>{q}</id>(.*?)</skill>', txt, re.DOTALL)
    if mm:
        print(f"\n=== {q} ===")
        print(mm.group(0)[:3000])
