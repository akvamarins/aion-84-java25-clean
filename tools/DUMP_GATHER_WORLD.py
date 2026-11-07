#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
WORLD = BASE / "client_data_bxml_converted/World"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')

# find 400080000
f = WORLD / "client_world_400080000.xml"
if not f.exists():
    print("not found, listing")
    print(list(WORLD.glob("*40008*")))
else:
    txt = read_utf16(f)
    print(f"Size {len(txt)//1024}KB")
    # find gather
    m = re.search(r'<gather.*?</gather>', txt, re.DOTALL)
    if m:
        print(m.group(0)[:2000])
    else:
        # search gather_src
        print("No <gather>, searching 'gather'")
        idx = txt.lower().find('gather')
        print(txt[idx-200:idx+1000][:2000])
        # count
        print(f"Count gather: {txt.lower().count('gather')}")
        # search object type gatherable
        # maybe <object> with type gather
        for mm in re.finditer(r'<object[^>]*gather[^>]*>.*?</object>', txt, re.DOTALL | re.IGNORECASE):
            print(mm.group(0)[:1000])
            break
