#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/World/WorldId.xml"

def read_auto(p):
    data = pathlib.Path(p).read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        return data.decode('utf-16')
    return data.decode('utf-8', errors='ignore')

txt = read_auto(BASE)
# структура: <world><id>302550000</id><name>IDLDF8_Lab</name> ?
m = re.findall(r'<world>.*?<id>(\d+)</id>.*?<name>([^<]+)</name>', txt, re.DOTALL)
for wid, name in m:
    if int(wid) >= 302400000 and int(wid) <= 302800000:
        print(wid, name)
