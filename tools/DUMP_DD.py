#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
p = BASE / "client_data_bxml_converted/Quest/data_driven_quest.xml"
data = p.read_bytes()
txt = data.decode('utf-16') if data[:2] in (b'\xff\xfe', b'\xfe\xff') else data.decode('utf-8', errors='ignore')
print(txt[:5000])
