#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Gather/gather_src.xml"
SERVER = BASE / "AL-Game/data/static_data/gatherables/gatherable_templates.xml"

def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')

ctxt = read_utf16(CLIENT)
sids = set(int(x) for x in re.findall(r'<gatherable_template id="(\d+)"', SERVER.read_text(encoding='utf-8', errors='ignore')))
print(f"Server gatherables: {len(sids)}")

# client ids
cids = re.findall(r'<id>(\d+)</id>', ctxt)
cids_int = set(int(x) for x in cids)
print(f"Client gather ids: {len(cids_int)}")

missing = sorted(cids_int - sids)
print(f"Missing in server: {len(missing)} sample {missing[:50]}")

# check Aphsaranta gatherables
for q in missing[:20]:
    idx = ctxt.find(f'<id>{q}</id>')
    snippet = ctxt[idx-200:idx+800]
    m = re.search(r'<name>([^<]+)</name>', snippet)
    name = m.group(1) if m else "?"
    print(f"{q}: {name}")
