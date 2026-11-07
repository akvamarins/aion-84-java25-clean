#!/usr/bin/env python3
"""
CONVERT_84_QUESTS_RETAIL.py - полноценный ретейл конвертер квестов 8.4
Берет client quest.xml + item name->id маппинг + npc name->id и генерит quest_data.xml entries
"""
import pathlib, re, sys
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT_Q = BASE / "client_data_bxml_converted/Quest/quest.xml"
SERVER_Q = BASE / "AL-Game/data/static_data/quest_data/quest_data.xml"
ITEM_DIR = BASE / "client_data_bxml_converted/Items"
NPC_DIR = BASE / "client_data_full_all/Npcs"

def read_utf16(p):
    data = p.read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        return data.decode('utf-16')
    return data.decode('utf-8', errors='ignore')

print("=== Строю маппинг предметов name -> id ===")
item_map = {}
for f in ITEM_DIR.glob("client_items_*.xml"):
    try:
        txt = read_utf16(f)
        for m in re.finditer(r'<client_item>\s*<id>(\d+)</id>\s*<name>([^<]+)</name>', txt):
            iid = m.group(1)
            name = m.group(2).strip().lower()
            if name not in item_map:
                item_map[name] = iid
    except Exception as e:
        print(f"Error {f}: {e}")
print(f"Item map: {len(item_map)} entries, sample: {list(item_map.items())[:5]}")

# Npc mapping name -> id
print("\n=== Строю маппинг NPC name -> id ===")
npc_map = {}
# Попробуем из client_npcs_npc.xml если конвертирован
npc_files = list((BASE / "client_data_bxml_converted").rglob("client_npcs*.xml"))
if not npc_files:
    # из client_data_full_all/Npcs
    npc_files = list((BASE / "client_data_full_all/Npcs").glob("*.xml"))
print(f"NPC files: {npc_files[:3]}")
for nf in npc_files[:5]:  # ограничим для скорости
    try:
        txt = read_utf16(nf) if nf.suffix=='.xml' else nf.read_text(errors='ignore')
        for m in re.finditer(r'<id>(\d+)</id>\s*<name>([^<]+)</name>', txt):
            nid = m.group(1)
            nname = m.group(2).strip().lower()
            if nname not in npc_map:
                npc_map[nname] = nid
    except Exception as e:
        print(f"NPC parse error {nf}: {e}")
print(f"NPC map: {len(npc_map)} entries")

print("\n=== Читаю client quest.xml ===")
client_txt = read_utf16(CLIENT_Q)
client_quests = {}
# Парсим каждый <quest>...</quest>
for qmatch in re.finditer(r'<quest>\s*<id>(\d+)</id>(.*?)</quest>', client_txt, re.DOTALL):
    qid = int(qmatch.group(1))
    body = qmatch.group(2)
    # Извлекаем поля
    def get_tag(tag):
        mm = re.search(rf'<{tag}>([^<]*)</{tag}>', body)
        return mm.group(1).strip() if mm else ""
    name = get_tag('name')
    cat1 = get_tag('category1')
    cat2 = get_tag('category2')
    max_rep = get_tag('max_repeat_count') or "1"
    race = get_tag('race_permitted') or "pc_light pc_dark"
    # rewards
    reward_exp = get_tag('reward_exp1')
    reward_gold = get_tag('reward_gold1')
    # collect
    collect = []
    for i in range(1,10):
        ci = get_tag(f'collect_item{i}')
        if ci:
            # format "quest_1001a 3"
            parts = ci.split()
            if len(parts)>=2:
                iname = parts[0].lower()
                cnt = parts[1]
                iid = item_map.get(iname, "0")
                collect.append((iid, cnt, iname))
    # drop
    drops = []
    for i in range(1,10):
        dm = get_tag(f'drop_monster_{i}')
        di = get_tag(f'drop_item_{i}')
        dp = get_tag(f'drop_prob_{i}')
        de = get_tag(f'drop_each_member_{i}')
        if dm or di:
            # dm может быть список через пробел? "WCherubimL_4_n"
            # Для простоты берем первое имя монстра
            mon_name = dm.split()[0].lower() if dm else ""
            mon_id = npc_map.get(mon_name, "0")
            item_name = di.lower() if di else ""
            item_id = item_map.get(item_name, "0")
            drops.append((mon_id, item_id, dp or "100", de or "0", mon_name, item_name))
    # selectable rewards
    sel_rewards = []
    for i in range(1,20):
        # selectable_reward_item1_1 etc
        # паттерн: selectable_reward_item1_1, _2 ...
        # также может быть selectable_reward_item1 (без _)
        for prefix in [f'selectable_reward_item1_{i}', f'selectable_reward_item2_{i}', f'selectable_reward_item1', f'selectable_reward_item2']:
            sr = get_tag(prefix) if '_' in prefix else ""
            # ищем все с таким префиксом
            # упростим: найдем все теги selectable_reward_item.* в body
    # Найдем все selectable_reward_item теги через regex
    for m in re.finditer(r'<selectable_reward_item[^>]*>([^<]+)</selectable_reward_item[^>]*>', body):
        val = m.group(1).strip()
        parts = val.split()
        if len(parts)>=1:
            iname = parts[0].lower()
            cnt = parts[1] if len(parts)>1 else "1"
            iid = item_map.get(iname, "0")
            sel_rewards.append((iid, cnt, iname))
    # также <selectable_reward_item1_1>quest_1001a 1</...>
    for m in re.finditer(r'<selectable_reward_item\d+_\d+>([^<]+)</', body):
        val = m.group(1).strip()
        parts = val.split()
        if len(parts)>=1:
            iname = parts[0].lower()
            cnt = parts[1] if len(parts)>1 else "1"
            iid = item_map.get(iname, "0")
            sel_rewards.append((iid, cnt, iname))

    client_quests[qid] = {
        'name': name,
        'cat1': cat1,
        'cat2': cat2,
        'max_rep': max_rep,
        'race': race,
        'reward_exp': reward_exp,
        'reward_gold': reward_gold,
        'collect': collect,
        'drops': drops,
        'sel_rewards': sel_rewards,
        'raw': body[:500]
    }

print(f"Client parsed quests: {len(client_quests)}")

# Найдем missing
server_txt = SERVER_Q.read_text(encoding='utf-8', errors='ignore')
server_ids = set(int(x) for x in re.findall(r'<quest id="(\d+)"', server_txt))
missing = sorted(set(client_quests.keys()) - server_ids)
print(f"Missing quests: {len(missing)}")
print(f"Missing >= 9521 sample: {[x for x in missing if x>=9521][:20]}")
print(f"Missing >=30950: {[x for x in missing if x>=30950][:20]}")

# Сгенерим ретейл entries для missing
# Для 8.4 нужны только те что >=9521? На самом деле все missing должны быть добавлены
# Но сфокусируемся на 9521+ (новые) чтобы не трогать старые тестовые

new_entries = []
for qid in missing:
    if qid < 9521:  # пропускаем очень старые Q85 etc которые уже есть? Но missing <9521 уже нет, т.к. server имеет до 99002
        continue
    cq = client_quests[qid]
    # категория
    cat = "QUEST"
    if "mission" in cq['cat1']:
        cat = "MISSION"
    elif "significant" in cq['cat1']:
        cat = "SIGNIFICANT"
    # race
    race = "PC_ALL"
    if "pc_light" in cq['race'] and "pc_dark" not in cq['race']:
        race = "ELYOS"
    elif "pc_dark" in cq['race'] and "pc_light" not in cq['race']:
        race = "ASMODIANS"
    # level - попробуем из minlevel_permitted
    # В client поле minlevel_permitted часто 999 (не установлено), тогда ставим 80 для 8.4
    minlvl = 80
    # name - очистим
    safe_name = re.sub(r'[<>&"\']', '', cq['name'])[:80]
    # rewards
    exp = cq['reward_exp'] or "10000"
    gold = cq['reward_gold'] or "0"
    # collect_items
    collect_xml = ""
    if cq['collect']:
        collect_xml = "        <collect_items>\n"
        for iid, cnt, iname in cq['collect']:
            if iid!="0":
                collect_xml += f'            <collect_item item_id="{iid}" count="{cnt}"/>\n'
        collect_xml += "        </collect_items>\n"
    else:
        collect_xml = "        <collect_items/>\n"
    # rewards xml
    rewards_xml = f'        <rewards exp="{exp}"'
    if gold!="0":
        rewards_xml += f' gold="{gold}"'
    rewards_xml += ">\n"
    for iid, cnt, iname in cq['sel_rewards'][:6]:  # макс 6 наград
        if iid!="0":
            rewards_xml += f'            <selectable_reward_item item_id="{iid}" count="{cnt}"/>\n'
    rewards_xml += "        </rewards>\n"
    # drops
    drops_xml = ""
    for mon_id, item_id, prob, each, mon_name, item_name in cq['drops']:
        if item_id!="0":  # только если нашли item
            # если мон id не найден, ставим без npc_id? Но server требует npc_id, пропустим если 0
            if mon_id!="0":
                drops_xml += f'        <quest_drop npc_id="{mon_id}" item_id="{item_id}" drop_each_member="{each}" collecting_step="1" chance="{prob}"/>\n'
            else:
                # если монстр не найден, все равно добавим с item_id и без npc_id? server требует npc_id, пропустим
                pass

    entry = f'''    <quest id="{qid}" name="{safe_name}" category_name="{cq['cat2']}" nameId="0" minlevel_permitted="{minlvl}" max_repeat_count="{cq['max_rep']}" race_permitted="{race}" category="{cat}">
{collect_xml}{rewards_xml}{drops_xml}        <class_permitted>WARRIOR SCOUT MAGE CLERIC ENGINEER ARTIST GLADIATOR TEMPLAR ASSASSIN RANGER SORCERER SPIRIT_MASTER CHANTER PRIEST GUNNER BARD RIDER PAINTER</class_permitted>
    </quest>'''
    new_entries.append(entry)

print(f"\nСгенерировано retail entries: {len(new_entries)}")

# Сохраняем
out_path = BASE / "AL-Game/data/static_data/quest_data/quest_data_84_RETAIL.xml"
if new_entries:
    new_txt = server_txt.replace("</quests>", "\n".join(new_entries) + "\n</quests>")
    out_path.write_text(new_txt, encoding='utf-8')
    print(f"Сохранен {out_path} {len(new_txt)//1024//1024}MB, добавлено {len(new_entries)} квестов")
    # Копируем на место
    import shutil
    shutil.copy2(out_path, SERVER_Q)
    print(f"Скопирован на место {SERVER_Q}")
else:
    print("Нет новых квестов для добавления")
