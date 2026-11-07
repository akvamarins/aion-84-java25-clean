#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
all_ids={}
for f in BASE.glob("*.xml"):
    txt = read_utf16(f)
    if not any(x in txt for x in ['IDF7','IDF8','IDLDF8','IDAphsar','LDF9']):
        continue
    parts = txt.split('<npc_client>')
    for part in parts[1:]:
        if any(x in part for x in ['IDF7','IDF8','IDLDF8','IDAphsar','LDF9']):
            m_id = re.search(r'<id>(\d+)</id>', part)
            m_name = re.search(r'<name>([^<]+)</name>', part)
            if m_id and m_name:
                nid=int(m_id.group(1))
                name=m_name.group(1)
                if nid>=200000:
                    all_ids[nid]=name
print(f"Total 8.4 related NPCs: {len(all_ids)}")
real=[]
fobj=[]
for nid,name in all_ids.items():
    if any(x in name for x in ['FOBJ','Condition','Area','Sensor','ItemUse','Boomup','CutScene','Check','Ctrl','Trap','RouteCtrl','ShapeChange','Homing']):
        fobj.append((nid,name))
    else:
        real.append((nid,name))
print(f"Real (no FOBJ etc): {len(real)}")
print(f"FOBJ etc: {len(fobj)}")
out1 = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/ALL_84_NPCS.txt"
out1.write_text("\n".join(f"{nid}|{name}" for nid,name in sorted(all_ids.items())), encoding='utf-8')
out2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
out2.write_text("\n".join(f"{nid}|{name}" for nid,name in sorted(real)), encoding='utf-8')
for nid,name in sorted(real)[:100]:
    print(nid,name)
