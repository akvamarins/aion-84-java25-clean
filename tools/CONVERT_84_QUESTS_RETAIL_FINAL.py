#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT_Q = BASE / "client_data_bxml_converted/Quest/quest.xml"
SERVER_BAK = BASE / "AL-Game/data/static_data/quest_data/quest_data.xml.bak.79fix"
SERVER_CUR = BASE / "AL-Game/data/static_data/quest_data/quest_data.xml"
ITEM_DIR = BASE / "client_data_bxml_converted/Items"
NPC_DIR = BASE / "client_data_bxml_converted/Npcs"

def read_utf16(p):
    data = p.read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        return data.decode('utf-16')
    return data.decode('utf-8', errors='ignore')

print("Item map...")
item_map = {}
for f in ITEM_DIR.glob("client_items_*.xml"):
    try:
        txt = read_utf16(f)
        for m in re.finditer(r'<client_item>\s*<id>(\d+)</id>\s*<name>([^<]+)</name>', txt):
            item_map[m.group(2).strip().lower()] = m.group(1)
    except:
        pass
print(f"Items: {len(item_map)}")

print("NPC map...")
npc_map = {}
for f in NPC_DIR.glob("*.xml"):
    try:
        txt = read_utf16(f)
        for m in re.finditer(r'<npc_client>\s*<id>(\d+)</id>\s*<name>([^<]+)</name>', txt):
            nid = m.group(1)
            nname = m.group(2).strip().lower()
            if nname not in npc_map:
                npc_map[nname] = nid
    except Exception as e:
        print(f"Err {f.name}: {e}")
print(f"NPCs: {len(npc_map)}")

# parse client quests
print("Parse client quests...")
client_txt = read_utf16(CLIENT_Q)
client_quests = {}
for qmatch in re.finditer(r'<quest>\s*<id>(\d+)</id>(.*?)</quest>', client_txt, re.DOTALL):
    qid = int(qmatch.group(1))
    body = qmatch.group(2)
    client_quests[qid] = body

# server ids from bak (12654)
bak_txt = SERVER_BAK.read_text(encoding='utf-8', errors='ignore')
server_ids = set(int(x) for x in re.findall(r'<quest id="(\d+)"', bak_txt))
missing = sorted(set(client_quests.keys()) - server_ids)
print(f"Missing from bak: {len(missing)}")

def parse_body(body):
    def get(tag):
        mm = re.search(rf'<{tag}>([^<]*)</{tag}>', body)
        return mm.group(1).strip() if mm else ""
    collect = []
    for i in range(1,10):
        ci = get(f'collect_item{i}')
        if ci:
            parts = ci.split()
            if len(parts)>=2:
                collect.append((parts[0].lower(), parts[1]))
    drops = []
    for i in range(1,10):
        dm = get(f'drop_monster_{i}')
        di = get(f'drop_item_{i}')
        dp = get(f'drop_prob_{i}') or "100"
        de = get(f'drop_each_member_{i}') or "0"
        if dm or di:
            mons = [x.strip().lower() for x in re.split(r'[, ]+', dm) if x.strip()] if dm else []
            if not mons and dm:
                mons = [dm.lower()]
            for mn in mons[:5]:
                drops.append((mn, di.lower() if di else "", dp, de))
            if not mons and di:
                drops.append(("", di.lower(), dp, de))
    sel = []
    for m in re.finditer(r'<selectable_reward_item\d+_\d+>([^<]+)</', body):
        val = m.group(1).strip()
        parts = val.split()
        if parts:
            sel.append((parts[0].lower(), parts[1] if len(parts)>1 else "1"))
    return {
        'name': get('name'),
        'cat1': get('category1'),
        'cat2': get('category2'),
        'max_rep': get('max_repeat_count') or "1",
        'race': get('race_permitted') or "pc_light pc_dark",
        'exp': get('reward_exp1') or "10000",
        'gold': get('reward_gold1') or "0",
        'collect': collect,
        'drops': drops,
        'sel': sel
    }

new_entries = []
for qid in missing:
    if qid < 9521:
        continue
    cq = parse_body(client_quests[qid])
    cat = "QUEST"
    if "mission" in cq['cat1']: cat="MISSION"
    elif "significant" in cq['cat1']: cat="SIGNIFICANT"
    race = "PC_ALL"
    if "pc_light" in cq['race'] and "pc_dark" not in cq['race']: race="ELYOS"
    elif "pc_dark" in cq['race'] and "pc_light" not in cq['race']: race="ASMODIANS"
    safe_name = re.sub(r'[<>&"\']', '', cq['name'])[:80]
    # collect xml
    coll_xml = ""
    has_coll = False
    for iname, cnt in cq['collect']:
        iid = item_map.get(iname, "0")
        if iid!="0":
            coll_xml += f'            <collect_item item_id="{iid}" count="{cnt}"/>\n'
            has_coll = True
    if has_coll:
        coll_xml = "        <collect_items>\n" + coll_xml + "        </collect_items>\n"
    else:
        coll_xml = "        <collect_items/>\n"
    # rewards
    rew_xml = f'        <rewards exp="{cq["exp"]}"'
    if cq['gold']!="0": rew_xml+=f' gold="{cq["gold"]}"'
    rew_xml+=">\n"
    for iname,cnt in cq['sel'][:6]:
        iid=item_map.get(iname,"0")
        if iid!="0":
            rew_xml+=f'            <selectable_reward_item item_id="{iid}" count="{cnt}"/>\n'
    rew_xml+="        </rewards>\n"
    # drops
    drop_xml=""
    for mon_name,item_name,prob,each in cq['drops']:
        iid=item_map.get(item_name,"0") if item_name else "0"
        if iid=="0": continue
        mid=npc_map.get(mon_name,"0")
        if mid=="0":
            # fuzzy
            for k,v in npc_map.items():
                if mon_name in k or k in mon_name:
                    mid=v
                    break
        if mid!="0":
            drop_xml+=f'        <quest_drop npc_id="{mid}" item_id="{iid}" drop_each_member="{each}" collecting_step="1" chance="{prob}"/>\n'
    entry=f'''    <quest id="{qid}" name="{safe_name}" category_name="{cq['cat2']}" nameId="0" minlevel_permitted="80" max_repeat_count="{cq['max_rep']}" race_permitted="{race}" category="{cat}">
{coll_xml}{rew_xml}{drop_xml}        <class_permitted>WARRIOR SCOUT MAGE CLERIC ENGINEER ARTIST GLADIATOR TEMPLAR ASSASSIN RANGER SORCERER SPIRIT_MASTER CHANTER PRIEST GUNNER BARD RIDER PAINTER</class_permitted>
    </quest>'''
    new_entries.append(entry)

print(f"New retail entries with NPC drops: {len(new_entries)}")
out = BASE / "AL-Game/data/static_data/quest_data/quest_data_84_RETAIL_FINAL.xml"
base = bak_txt
new_txt = base.replace("</quests>", "\n".join(new_entries) + "\n</quests>")
out.write_text(new_txt, encoding='utf-8')
print(f"Saved {out} {len(new_txt)//1024//1024}MB")
import shutil
shutil.copy2(out, SERVER_CUR)
print("Copied to quest_data.xml")
