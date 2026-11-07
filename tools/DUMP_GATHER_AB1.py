#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/World/client_world_ab1_core_01.xml"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
txt = read_utf16(BASE)
print(f"Size {len(txt)//1024}KB")
# find gather
idx = txt.lower().find('gather')
print(f"gather count {txt.lower().count('gather')}")
if idx!=-1:
    print(txt[idx-200:idx+1000][:2000])
# find object
for m in re.finditer(r'<object[^>]*>.*?</object>', txt, re.DOTALL):
    if 'gather' in m.group(0).lower() or '409276' in m.group(0):
        print(m.group(0)[:1000])
        break
# maybe gatherable
for m in re.finditer(r'<gatherable.*?</gatherable>', txt, re.DOTALL|re.IGNORECASE):
    print(m.group(0)[:1000])
    break
# search 409276
idx2 = txt.find('409276')
if idx2!=-1:
    print(txt[idx2-500:idx2+500])
