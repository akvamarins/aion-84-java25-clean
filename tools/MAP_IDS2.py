#!/usr/bin/env python3
import pathlib, re
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/World/WorldId.xml"
data = p.read_bytes()
if data[:2] == b'\xff\xfe' or data[:2] == b'\xfe\xff':
    txt = data.decode('utf-16')
else:
    txt = data.decode('utf-8', errors='ignore')
# format <data id="302550000" ...>IDLDF8_Lab</data>
for m in re.finditer(r'<data[^>]*id="(\d+)"[^>]*>([^<]+)</data>', txt):
    wid = m.group(1)
    name = m.group(2)
    if int(wid) >= 302400000 and int(wid) <= 302800000:
        print(f"{wid} = {name}")
