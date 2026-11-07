#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Gather/gather_src.xml"
SERVER = BASE / "AL-Game/data/static_data/gatherables/gatherable_templates.xml"

def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')

ctxt = read_utf16(CLIENT)
stxt = SERVER.read_text(encoding='utf-8', errors='ignore')

# find existing ldf9 template to copy
m = re.search(r'<gatherable_template id="409\d+".*?</gatherable_template>', stxt, re.DOTALL)
if not m:
    # find any 4092xx
    m = re.search(r'<gatherable_template id="4092\d+".*?</gatherable_template>', stxt, re.DOTALL)
print(f"Sample existing: {m.group(0)[:500] if m else 'not found'}")

# get missing details from client
for qid in [409276,409277,409278]:
    idx = ctxt.find(f'<id>{qid}</id>')
    snippet = ctxt[idx-100:idx+2000]
    print(f"\n=== {qid} client snippet ===")
    print(snippet[:1500])

# Now generate templates based on existing pattern
# Look at last ldf9 template structure
# We'll create 3 new based on 409275 if exists, else generic
base_tpl = None
for mid in [409275,409274,409270,409200]:
    mm = re.search(rf'<gatherable_template id="{mid}".*?</gatherable_template>', stxt, re.DOTALL)
    if mm:
        base_tpl = mm.group(0)
        print(f"\nUsing base {mid}")
        break
if not base_tpl:
    # use any
    mm = re.search(r'<gatherable_template id="400001".*?</gatherable_template>', stxt, re.DOTALL)
    base_tpl = mm.group(0) if mm else None

new_entries=[]
for qid, name, res in [(409276,'gb_source_metal_ldf9_80a','METAL'),(409277,'gb_source_plant_ldf9_80a','PLANT'),(409278,'gb_source_herb_ldf9_80a','HERB')]:
    if base_tpl:
        nt = re.sub(r'id="\d+"', f'id="{qid}"', base_tpl, count=1)
        # ensure name
        nt = re.sub(r'name="[^"]+"', f'name="{name}"', nt, count=1)
        new_entries.append(nt)
    else:
        nt = f'    <gatherable_template id="{qid}" name="{name}" level="85" required_level="1" harvest_skill="0" result_item_id="0" />'
        new_entries.append(nt)

out = stxt.replace('</gatherable_templates>', '\n'.join(new_entries) + '\n</gatherable_templates>')
# if file uses <list> root
if '</gatherable_templates>' not in stxt:
    # try different root
    out = stxt.replace('</gatherable_data>', '\n'.join(new_entries) + '\n</gatherable_data>')

# write
import shutil
shutil.copy2(SERVER, SERVER.with_suffix('.xml.bak.gather'))
SERVER.write_text(out, encoding='utf-8')
print(f"\nSaved new gatherable_templates.xml with {len(new_entries)} new entries")
print(f"Now total: {out.count('<gatherable_template')}")
