#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/Skills/client_skills.xml"
data = CLIENT.read_bytes()
txt = data.decode('utf-16') if data[:2]==b'\xff\xfe' or data[:2]==b'\xfe\xff' else data.decode('utf-8', errors='ignore')
# server ids
SERVER = BASE / "AL-Game/data/static_data/skills/skill_templates.xml"
stxt = SERVER.read_text(encoding='utf-8', errors='ignore')
srv_ids = set(int(x) for x in re.findall(r'<skill_template skill_id="(\d+)"', stxt))

parts = txt.split('<skill_base_client>')
missing=[]
for p in parts[1:]:
    m_id = re.search(r'<id>(\d+)</id>', p)
    if not m_id: continue
    sid = int(m_id.group(1))
    if sid in srv_ids: continue
    m_name = re.search(r'<name>([^<]+)</name>', p)
    m_grp = re.search(r'<skill_group_name>([^<]+)</skill_group_name>', p)
    name = m_name.group(1) if m_name else "?"
    grp = m_grp.group(1) if m_grp else "?"
    missing.append((sid,name,grp))

print(f"Missing total {len(missing)}")
# filter player-like
player=[]
mob=[]
for sid,name,grp in missing:
    if name.startswith('ID') or 'Aphsar' in name or 'Dungeon' in name or 'water' in name.lower():
        mob.append((sid,name,grp))
    else:
        player.append((sid,name,grp))

print(f"\nPlayer-like missing {len(player)}:")
for x in player[:50]:
    print(x)

print(f"\nMob/Instance missing {len(mob)}:")
for x in mob[:50]:
    print(x)
