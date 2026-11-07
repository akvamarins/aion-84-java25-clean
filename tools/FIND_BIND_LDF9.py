#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
# search for binding stone ldf9
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if 'LDF9' in txt and 'Binding' in txt:
        # find
        for m in re.finditer(r'<client_npc>.*?LDF9.*?Binding.*?</client_npc>', txt, re.DOTALL):
            block = m.group(0)
            if 'LDF9' in block:
                print(block[:1000])
                print("---")
        # also search by name
    if 'ldf9' in txt.lower() and 'binding' in txt.lower():
        print(f"Found in {f.name}")
