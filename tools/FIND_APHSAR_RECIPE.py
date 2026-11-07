#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Items/client_combine_recipe.xml"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
txt = read_utf16(BASE)
# find recipes with LDF9 or Aphsar or 152003
for part in txt.split('<client_combine_recipe>')[1:]:
    if 'LDF9' in part or 'Aphsar' in part or '152003' in part or 'aphsar' in part.lower():
        # extract id and product
        m_id = re.search(r'<id>(\d+)</id>', part)
        m_prod = re.search(r'<product>([^<]+)</product>', part)
        if m_id and m_prod:
            print(f"{m_id.group(1)} {m_prod.group(1)}")
            # print full
            print(part[:2000])
            print("---")
            # break after 20
