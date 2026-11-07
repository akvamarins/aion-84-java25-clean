#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Items/client_items_armor_1.xml"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
txt = read_utf16(CLIENT)
# first item
import re
m = re.search(r'<client_item>.*?</client_item>', txt, re.DOTALL)
if m:
    print(m.group(0)[:3000])
