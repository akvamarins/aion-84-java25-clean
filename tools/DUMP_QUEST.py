#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT_Q = BASE / "client_data_bxml_converted/Quest/quest.xml"

def read_auto(p):
    data = p.read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        return data.decode('utf-16')
    return data.decode('utf-8', errors='ignore')

txt = read_auto(CLIENT_Q)
# Найдем квест 18000+ который связан с Aphsaranta
m = re.search(r'<quest>\s*<id>18\d+</id>.*?</quest>', txt, re.DOTALL)
if m:
    print(m.group(0)[:5000])

# Также найдем квест 1001 полный
m2 = re.search(r'<quest>\s*<id>1001</id>.*?</quest>', txt, re.DOTALL)
if m2:
    print("\n--- Q1001 ---\n")
    print(m2.group(0)[:10000])
