#!/usr/bin/env python3
import re, pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/World"

def read_auto(p):
    data = p.read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        return data.decode('utf-16')
    try:
        return data.decode('utf-8')
    except:
        return data.decode('utf-16', errors='ignore')

# читаем Gab2_01
for fname in ["client_world_gab2_01.xml", "client_world_idaphsar.xml", "client_direct_portal.xml"]:
    path = CLIENT / fname
    if not path.exists():
        print(f"NO {fname}")
        continue
    txt = read_auto(path)
    print(f"\n=== {fname} {len(txt)} chars ===")
    print(txt[:2000])
    # попробуем найти <npc> или <object>
    m = re.findall(r'<[^>]+>', txt)
    print(f"Tags sample: {m[:20]}")
    # ищем pos
    coords = re.findall(r'x="([\d\.]+)"\s+y="([\d\.]+)"\s+z="([\d\.]+)"', txt)[:5]
    print(f"coords sample: {coords}")
