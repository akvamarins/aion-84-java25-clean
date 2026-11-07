#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs/client_npcs_npc.xml"
data = p.read_bytes()
txt = data.decode('utf-16') if data[:2] in (b'\xff\xfe', b'\xfe\xff') else data.decode('utf-8', errors='ignore')
print(txt[:5000])
