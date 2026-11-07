#!/usr/bin/env python3
import pathlib, re
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/World/WorldId.xml"
data = p.read_bytes()
txt = data.decode('utf-16') if data[:2] in (b'\xff\xfe', b'\xfe\xff') else data.decode('utf-8', errors='ignore')
for m in re.finditer(r'<data[^>]*id="(\d+)"[^>]*>([^<]+)</data>', txt):
    wid = int(m.group(1))
    name = m.group(2)
    if 302400000 <= wid <= 302800000 or 302000000 <= wid <= 302700000:
        print(f"{wid} = {name}")
print("--- all with LDF8 / F7 / F8 ---")
for m in re.finditer(r'<data[^>]*id="(\d+)"[^>]*>([^<]+)</data>', txt):
    name = m.group(2)
    if "LDF8" in name or "F7" in name or "F8" in name:
        print(f"{m.group(1)} = {name}")
