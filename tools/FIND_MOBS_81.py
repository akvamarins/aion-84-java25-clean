#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs"
def read_utf16(p):
    d=p.read_bytes()
    return d.decode('utf-16') if d[:2]==b'\xff\xfe' or d[:2]==b'\xfe\xff' else d.decode('utf-8', errors='ignore')
# search monster file for apsar
f = BASE / "client_npcs_monster.xml"
txt = read_utf16(f)
parts = txt.split('<npc_client>')
print(f"Total parts {len(parts)}")
# find id range for apsaranta mobs - maybe level 81-85?
count=0
for part in parts[1:]:
    # check level
    m_level = re.search(r'<level>(\d+)</level>', part)
    m_id = re.search(r'<id>(\d+)</id>', part)
    m_name = re.search(r'<name>([^<]+)</name>', part)
    if m_level and m_id and m_name:
        lvl = int(m_level.group(1))
        if lvl>=80 and lvl<=86:
            # check if id in range 240k+?
            nid = int(m_id.group(1))
            if nid>240000 and nid<300000:
                print(f"{nid} - {m_name.group(1)} lvl {lvl}")
                count+=1
                if count>50:
                    break
