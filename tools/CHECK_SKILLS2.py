#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
SERVER = BASE / "AL-Game/data/static_data/skills/skill_templates.xml"

def read_utf16(p):
    d = p.read_bytes()
    return d.decode('utf-16') if d[:2] in (b'\xff\xfe', b'\xfe\xff') else d.decode('utf-8', errors='ignore')

print("Client...")
ctxt = read_utf16(CLIENT)
cids = re.findall(r'<id>(\d+)</id>', ctxt)
cids_int = set(int(x) for x in cids)
print(f"Client unique: {len(cids_int)}")

print("Server...")
stxt = SERVER.read_text(encoding='utf-8', errors='ignore')
sids = re.findall(r'<skill_template skill_id="(\d+)"', stxt)
sids_int = set(int(x) for x in sids)
print(f"Server unique: {len(sids_int)}")

missing = sorted(cids_int - sids_int)
print(f"Missing in server: {len(missing)}")
print(missing[:100])

# Painter check - in client_skills.xml class field?
# Structure: <skill><id>...<class>PAINTER</class> ?
# Let's search
painter = []
for m in re.finditer(r'<skill>.*?<id>(\d+)</id>.*?<class>([^<]+)</class>.*?</skill>', ctxt, re.DOTALL):
    sid = int(m.group(1))
    cls = m.group(2)
    if 'PAINTER' in cls.upper():
        painter.append(sid)
print(f"\nPainter skills client: {len(painter)} sample {sorted(painter)[:30]}")

# Server painter?
painter_srv = []
for m in re.finditer(r'<skill_template skill_id="(\d+)"[^>]*name_desc="[^"]*PAINTER[^"]*"', stxt, re.IGNORECASE):
    painter_srv.append(int(m.group(1)))
# alternative: check skill_group contains painter?
for m in re.finditer(r'<skill_template skill_id="(\d+)"[^>]*skill_group="[^"]*PAINTER', stxt, re.IGNORECASE):
    painter_srv.append(int(m.group(1)))
print(f"Painter skills server (by name_desc/group): {len(set(painter_srv))} sample {sorted(set(painter_srv))[:30]}")

# High IDs
high_missing = [x for x in missing if x > 20000]
print(f"\nHigh ID missing >20000: {len(high_missing)} sample {high_missing[:50]}")
# Also check skills that are in client but have level 85-90 (8.4)
