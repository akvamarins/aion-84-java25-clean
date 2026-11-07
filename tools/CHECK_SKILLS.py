#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
SERVER = BASE / "AL-Game/data/static_data/skills/skill_templates.xml"

def read_utf16(p):
    d = p.read_bytes()
    return d.decode('utf-16') if d[:2] in (b'\xff\xfe', b'\xfe\xff') else d.decode('utf-8', errors='ignore')

print("Client parse...")
ctxt = read_utf16(CLIENT)
# <id>... client_skills has structure <skill><id> etc?
cids = re.findall(r'<id>(\d+)</id>', ctxt)
cids_int = set(int(x) for x in cids)
print(f"Client skill ids occurrences: {len(cids)} unique: {len(cids_int)}")

print("Server parse...")
stxt = SERVER.read_text(encoding='utf-8', errors='ignore')
sids = re.findall(r'<skill_template id="(\d+)"', stxt)
sids_int = set(int(x) for x in sids)
print(f"Server skill_templates: {len(sids)} unique: {len(sids_int)}")

missing = sorted(cids_int - sids_int)
print(f"Missing in server vs client: {len(missing)}")
print(missing[:100])

# check painter
print("\nPainter skills in client:")
# look for class
painter_skills = []
for m in re.finditer(r'<skill>.*?<id>(\d+)</id>.*?<class>([^<]+)</class>.*?</skill>', ctxt, re.DOTALL):
    sid = int(m.group(1))
    cls = m.group(2)
    if 'painter' in cls.lower() or 'artist' in cls.lower():
        painter_skills.append(sid)
print(f"Painter count client: {len(painter_skills)} sample {sorted(set(painter_skills))[:30]}")

# server painter
painter_srv = []
for m in re.finditer(r'<skill_template id="(\d+)"[^>]*>', stxt):
    # need to check nearby class
    pass

# check high ids > 30000 which are usually new
high = [x for x in missing if x > 20000]
print(f"High ID missing >20000: {len(high)} sample {high[:50]}")
