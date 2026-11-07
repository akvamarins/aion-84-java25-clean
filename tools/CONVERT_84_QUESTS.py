#!/usr/bin/env python3
"""
CONVERT_84_QUESTS.py - находит новые квесты 8.4 и генерит заглушки для quest_data.xml
"""
import re, pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT_Q = BASE / "client_data_bxml_converted/Quest/quest.xml"
SERVER_Q = BASE / "AL-Game/data/static_data/quest_data/quest_data.xml"

def read_auto(p):
    data = p.read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        return data.decode('utf-16')
    return data.decode('utf-8', errors='ignore')

print("Читаю client quest.xml 31MB...")
client_txt = read_auto(CLIENT_Q)
client_ids = {}
# <quest><id>85</id>
for m in re.finditer(r'<quest>\s*<id>(\d+)</id>.*?<name>([^<]+)</name>.*?<category1>([^<]+)</category1>.*?<category2>([^<]+)</category2>', client_txt, re.DOTALL):
    qid = int(m.group(1))
    name = m.group(2)
    cat1 = m.group(3)
    cat2 = m.group(4)
    client_ids[qid] = (name, cat1, cat2)

print(f"Client quests: {len(client_ids)}")

print("Читаю server quest_data.xml 9.6MB...")
server_txt = SERVER_Q.read_text(encoding='utf-8', errors='ignore')
server_ids = set()
for m in re.finditer(r'<quest id="(\d+)"', server_txt):
    server_ids.add(int(m.group(1)))

print(f"Server quests: {len(server_ids)}")

new_ids = sorted(set(client_ids.keys()) - server_ids)
print(f"\nНовых квестов в 8.4 которых нет в сервере 7.9: {len(new_ids)}")
# Покажем первые 50 и последние, с фильтром на Aphsaranta
for qid in new_ids[:100]:
    name, c1, c2 = client_ids[qid]
    if qid >= 18000:  # новые зоны обычно 18k+
        print(f"  {qid} = {name} | {c1} | {c2}")

# Найдем квесты для новых локаций
aphsaranta_q = []
for qid in new_ids:
    name, c1, c2 = client_ids[qid]
    # c2 содержит зону типа STR_QUEST_ZONE_GAb1_01 и т.д.
    if "GAb" in c2 or "Aphsar" in c2 or "LDF8" in c2 or "F7" in c2 or "F8" in c2 or "IDAphsar" in name:
        aphsaranta_q.append(qid)

print(f"\nКвестов связанных с Aphsaranta/Stella/Prometun/Beninerk (по зоне): {len(aphsaranta_q)}")
for qid in aphsaranta_q[:50]:
    name, c1, c2 = client_ids[qid]
    print(f"  {qid} = {name} | {c2}")

# Генерим заглушки для quest_data.xml
# Формат server: <quest id="..." name="..." ...> <collect_items/>...
out_path = BASE / "AL-Game/data/static_data/quest_data/quest_data_84_NEW.xml"
# Берем оригинальный server и добавляем новые

new_entries = []
for qid in new_ids:
    if qid < 18000:  # пропускаем старые тестовые
        continue
    name, c1, c2 = client_ids[qid]
    # Экранируем имя
    safe_name = re.sub(r'[<>&"]', '', name)[:50]
    entry = f'''    <quest id="{qid}" name="{safe_name}" category_name="{c2}" nameId="0" minlevel_permitted="80" max_repeat_count="1" race_permitted="PC_ALL" category="QUEST">
        <collect_items/>
        <rewards exp="10000" gold="10000"/>
        <class_permitted>WARRIOR SCOUT MAGE CLERIC ENGINEER ARTIST GLADIATOR TEMPLAR ASSASSIN RANGER SORCERER SPIRIT_MASTER CHANTER PRIEST GUNNER BARD RIDER PAINTER</class_permitted>
    </quest>'''
    new_entries.append(entry)

print(f"\nГенерирую {len(new_entries)} заглушек для новых квестов >=18000")

if new_entries:
    # Вставим перед </quests>
    if "</quests>" in server_txt:
        new_txt = server_txt.replace("</quests>", "\n".join(new_entries) + "\n</quests>")
        out_path.write_text(new_txt, encoding='utf-8')
        print(f"Сохранен {out_path} {len(new_txt)//1024//1024}MB")
    else:
        print("Не найден </quests>")
else:
    print("Нет новых квестов для генерации")
