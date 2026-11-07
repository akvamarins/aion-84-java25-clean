#!/usr/bin/env python3
"""
CONVERT_84_QUESTS_RETAIL_V2.py - с NPC маппингом
"""
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT_Q = BASE / "client_data_bxml_converted/Quest/quest.xml"
SERVER_Q = BASE / "AL-Game/data/static_data/quest_data/quest_data.xml"
ITEM_DIR = BASE / "client_data_bxml_converted/Items"
NPC_DIR = BASE / "client_data_bxml_converted/Npcs"

def read_utf16(p):
    data = p.read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        return data.decode('utf-16')
    return data.decode('utf-8', errors='ignore')

print("=== Item map ===")
item_map = {}
for f in ITEM_DIR.glob("client_items_*.xml"):
    try:
        txt = read_utf16(f)
        for m in re.finditer(r'<client_item>\s*<id>(\d+)</id>\s*<name>([^<]+)</name>', txt):
            item_map[m.group(2).strip().lower()] = m.group(1)
    except:
        pass
print(f"Item map: {len(item_map)}")

print("\n=== NPC map (из client_npcs_*.xml) ===")
npc_map = {}
for f in NPC_DIR.glob("client_npcs*.xml"):
    try:
        txt = read_utf16(f)
        # <client_npc><id>...<name>...
        for m in re.finditer(r'<client_npc>\s*<id>(\d+)</id>\s*<name>([^<]+)</name>', txt):
            nid = m.group(1)
            nname = m.group(2).strip().lower()
            if nname not in npc_map:
                npc_map[nname] = nid
        # также <client_monster>?
        for m in re.finditer(r'<client_monster>\s*<id>(\d+)</id>\s*<name>([^<]+)</name>', txt):
            nid = m.group(1)
            nname = m.group(2).strip().lower()
            if nname not in npc_map:
                npc_map[nname] = nid
    except Exception as e:
        print(f"Err {f.name}: {e}")
print(f"NPC map: {len(npc_map)}, sample: {list(npc_map.items())[:5]}")

# Проверим конкретный моб WCherubimL_4_n
test_names = ["wcherubiml_4_n", "ab1_1131_guard_da_c_1", "ab1_1131_guard", "cherubim"]
for tn in test_names:
    print(f"{tn} -> {npc_map.get(tn, 'NOT FOUND')}")

print("\n=== Парсю client quest.xml ===")
client_txt = read_utf16(CLIENT_Q)
client_quests = {}
for qmatch in re.finditer(r'<quest>\s*<id>(\d+)</id>(.*?)</quest>', client_txt, re.DOTALL):
    qid = int(qmatch.group(1))
    body = qmatch.group(2)
    def get_tag(tag):
        mm = re.search(rf'<{tag}>([^<]*)</{tag}>', body)
        return mm.group(1).strip() if mm else ""
    # только для missing позже, но парсим все
    client_quests[qid] = body

print(f"Client quests total: {len(client_quests)}")

# Найдем missing
server_txt = SERVER_Q.read_text(encoding='utf-8', errors='ignore')
server_ids = set(int(x) for x in re.findall(r'<quest id="(\d+)"', server_txt))
missing = sorted(set(client_quests.keys()) - server_ids)
print(f"Missing: {len(missing)}")

# Перегенерим только missing с NPC дропами
# Для этого перепарсим полностью как в V1 но с npc_map
def parse_quest_body(body):
    def get_tag(tag):
        mm = re.search(rf'<{tag}>([^<]*)</{tag}>', body)
        return mm.group(1).strip() if mm else ""
    name = get_tag('name')
    cat1 = get_tag('category1')
    cat2 = get_tag('category2')
    max_rep = get_tag('max_repeat_count') or "1"
    race = get_tag('race_permitted') or "pc_light pc_dark"
    reward_exp = get_tag('reward_exp1')
    reward_gold = get_tag('reward_gold1')
    collect = []
    for i in range(1,10):
        ci = get_tag(f'collect_item{i}')
        if ci:
            parts = ci.split()
            if len(parts)>=2:
                collect.append((parts[0].lower(), parts[1]))
    drops = []
    for i in range(1,10):
        dm = get_tag(f'drop_monster_{i}')
        di = get_tag(f'drop_item_{i}')
        dp = get_tag(f'drop_prob_{i}') or "100"
        de = get_tag(f'drop_each_member_{i}') or "0"
        if dm or di:
            mon_names = dm.lower().split(',') if dm else []
            mon_names = [x.strip().split()[0] for x in mon_names if x.strip()]
            # если монстров несколько через запятую, берем все
            for mn in mon_names[:3]:  # ограничим 3 для теста
                drops.append((mn, di.lower() if di else "", dp, de))
            if not mon_names and di:
                drops.append(("", di.lower(), dp, de))
    sel_rewards = []
    for m in re.finditer(r'<selectable_reward_item\d+_\d+>([^<]+)</', body):
        val = m.group(1).strip()
        parts = val.split()
        if parts:
            sel_rewards.append((parts[0].lower(), parts[1] if len(parts)>1 else "1"))
    return {
        'name': name, 'cat1': cat1, 'cat2': cat2, 'max_rep': max_rep, 'race': race,
        'reward_exp': reward_exp, 'reward_gold': reward_gold,
        'collect': collect, 'drops': drops, 'sel_rewards': sel_rewards
    }

new_entries = []
for qid in missing:
    if qid < 9521:
        continue
    body = client_quests[qid]
    cq = parse_quest_body(body)
    cat = "QUEST"
    if "mission" in cq['cat1']: cat = "MISSION"
    elif "significant" in cq['cat1']: cat = "SIGNIFICANT"
    race = "PC_ALL"
    if "pc_light" in cq['race'] and "pc_dark" not in cq['race']: race = "ELYOS"
    elif "pc_dark" in cq['race'] and "pc_light" not in cq['race']: race = "ASMODIANS"
    safe_name = re.sub(r'[<>&"\']', '', cq['name'])[:80]
    exp = cq['reward_exp'] or "10000"
    gold = cq['reward_gold'] or "0"
    # collect
    collect_xml = "        <collect_items>\n"
    has_collect = False
    for iname, cnt in cq['collect']:
        iid = item_map.get(iname, "0")
        if iid!="0":
            collect_xml += f'            <collect_item item_id="{iid}" count="{cnt}"/>\n'
            has_collect = True
    collect_xml += "        </collect_items>\n" if has_collect else ""
    if not has_collect:
        collect_xml = "        <collect_items/>\n"
    # rewards
    rewards_xml = f'        <rewards exp="{exp}"'
    if gold!="0": rewards_xml += f' gold="{gold}"'
    rewards_xml += ">\n"
    for iname, cnt in cq['sel_rewards'][:6]:
        iid = item_map.get(iname, "0")
        if iid!="0":
            rewards_xml += f'            <selectable_reward_item item_id="{iid}" count="{cnt}"/>\n'
    rewards_xml += "        </rewards>\n"
    # drops
    drops_xml = ""
    for mon_name, item_name, prob, each in cq['drops']:
        item_id = item_map.get(item_name, "0") if item_name else "0"
        if item_id=="0": continue
        mon_id = npc_map.get(mon_name, "0") if mon_name else "0"
        if mon_id!="0":
            drops_xml += f'        <quest_drop npc_id="{mon_id}" item_id="{item_id}" drop_each_member="{each}" collecting_step="1" chance="{prob}"/>\n'
        else:
            # если монстр не найден, попробуем найти по части имени
            # ищем в npc_map ключи содержащие mon_name
            found = None
            for k,v in npc_map.items():
                if mon_name in k or k in mon_name:
                    found = v
                    break
            if found:
                drops_xml += f'        <quest_drop npc_id="{found}" item_id="{item_id}" drop_each_member="{each}" collecting_step="1" chance="{prob}"/>\n'

    entry = f'''    <quest id="{qid}" name="{safe_name}" category_name="{cq['cat2']}" nameId="0" minlevel_permitted="80" max_repeat_count="{cq['max_rep']}" race_permitted="{race}" category="{cat}">
{collect_xml}{rewards_xml}{drops_xml}        <class_permitted>WARRIOR SCOUT MAGE CLERIC ENGINEER ARTIST GLADIATOR TEMPLAR ASSASSIN RANGER SORCERER SPIRIT_MASTER CHANTER PRIEST GUNNER BARD RIDER PAINTER</class_permitted>
    </quest>'''
    new_entries.append(entry)

print(f"\nСгенерировано retail V2 entries: {len(new_entries)}")

# Сохраняем поверх предыдущего файла
# Сначала восстановим оригинал из бекапа если есть
bak = BASE / "AL-Game/data/static_data/quest_data/quest_data.xml.bak.79fix"
if bak.exists():
    base_txt = bak.read_text(encoding='utf-8', errors='ignore')
    # но в бекапе 79, а нам нужен текущий 84_RETAIL как база? Возьмем текущий сервер файл как базу для добавления дропов
    base_txt = SERVER_Q.read_text(encoding='utf-8', errors='ignore')
    # Удалим старые сгенерированные 849 чтобы не дублировать
    # Найдем и удалим квесты с id >=9521 которые были добавлены в прошлый раз
    base_txt = re.sub(r'\s*<quest id="(?:95[2-9]\d|9[6-9]\d\d|3095\d|3100\d|340\d\d)"[^>]*>.*?</quest>\s*', '', base_txt, flags=re.DOTALL)
    # Пересчитаем server_ids после удаления? проще просто добавить новые
    server_txt_clean = base_txt
else:
    server_txt_clean = SERVER_Q.read_text(encoding='utf-8', errors='ignore')

# Добавим новые
if new_entries:
    new_txt = server_txt_clean.replace("</quests>", "\n".join(new_entries) + "\n</quests>")
    out_path = BASE / "AL-Game/data/static_data/quest_data/quest_data_84_RETAIL_V2.xml"
    out_path.write_text(new_txt, encoding='utf-8')
    print(f"Сохранен {out_path} {len(new_txt)//1024//1024}MB")
    import shutil
    shutil.copy2(out_path, SERVER_Q)
    print(f"Скопирован на место")
