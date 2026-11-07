#!/usr/bin/env python3
import pathlib, re, xml.etree.ElementTree as ET
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
OUT = BASE / "AL-Game/data/static_data"

# Читаем npc_teleporter.xml чтобы найти max и структуру
path = OUT / "npc_teleporter.xml"
txt = path.read_text(encoding='utf-8', errors='ignore')
# Пример: <npc_teleporter npc_id="203725" ...><teleport loc_id="..." ...
# Найдем все npc_id телепортеров из Sanctum/Pandaemonium
npc_ids = re.findall(r'<npc_teleporter npc_id="(\d+)"', txt)
print(f"Всего npc_teleporter записей: {len(npc_ids)} уникальных: {len(set(npc_ids))}")
# Берем пару основных: 203725 (Sanctum), 203996 (Pandaemonium) - стандартные
# Добавим новые телепорты для Aphsaranta

# Читаем новые loc_id из teleport_location.xml
tele_txt = (OUT / "teleport_location.xml").read_text(encoding='utf-8')
new_locs = {}
for m in re.finditer(r'loc_id="(\d+)" mapid="(30\d+|800\d+|400080000)" name="([^"]+)"', tele_txt):
    loc_id = int(m.group(1))
    mapid = m.group(2)
    name = m.group(3)
    if loc_id >= 893:  # наши новые
        new_locs[loc_id] = (mapid, name)

print(f"Новые loc_id для добавления в телепортеры: {len(new_locs)}")
for lid, (mid, name) in sorted(new_locs.items()):
    print(f"  {lid} -> {mid} {name}")

# Генерим добавки: для NPC 831331 (Aphsaranta hub) и для Sanctum/Pandaemonium телепортеров
# Формат: <npc_teleporter npc_id="831331" ...> <teleport loc_id="..." price="10000"/> ...

# Найдем существующую запись для 831331 если есть
if 'npc_id="831331"' in txt:
    print("NPC 831331 уже есть в файле, добавлю к нему новые loc")
    # вставим новые <teleport> внутрь его блока
    pattern = r'(<npc_teleporter npc_id="831331"[^>]*>)(.*?)(</npc_teleporter>)'
    def add_ports(m):
        start = m.group(1)
        inner = m.group(2)
        end = m.group(3)
        # добавим недостающие
        additions = ""
        for lid in new_locs:
            if f'loc_id="{lid}"' not in inner:
                additions += f'\n        <teleport loc_id="{lid}" price="10000"/>'
        return start + inner + additions + "\n    " + end
    new_txt, n = re.subn(pattern, add_ports, txt, flags=re.DOTALL)
    if n==0:
        print("Не удалось найти блок 831331, создам новый")
        new_txt = txt
    else:
        txt = new_txt
else:
    # создаем новый блок
    print("Создаю новый блок для 831331")
    block = f'    <npc_teleporter npc_id="831331">\n'
    for lid in sorted(new_locs.keys()):
        block += f'        <teleport loc_id="{lid}" price="10000"/>\n'
    block += '    </npc_teleporter>\n</npc_teleporters>'
    txt = txt.replace("</npc_teleporters>", block)

# Также добавим Aphsaranta телепорт к основным телепортерам Sanctum (203725) и Pandaemonium (203996)
# чтобы игроки могли попасть из столицы в Aphsaranta

# Найдем Aphsaranta core loc_id
aphsaranta_core_loc = None
for lid, (mid, name) in new_locs.items():
    if mid == "400080000":
        aphsaranta_core_loc = lid
        break
if not aphsaranta_core_loc:
    # возьмем первый Gab2
    for lid, (mid, name) in new_locs.items():
        if mid.startswith("80009"):
            aphsaranta_core_loc = lid
            break

print(f"Aphsaranta core loc_id = {aphsaranta_core_loc}")

for main_npc in ["203725", "203996", "204004", "204174"]: # Sanctum/Panda teleporter ids
    pattern = rf'(<npc_teleporter npc_id="{main_npc}"[^>]*>)(.*?)(</npc_teleporter>)'
    def add_aphs(m):
        if aphsaranta_core_loc is None:
            return m.group(0)
        inner = m.group(2)
        if f'loc_id="{aphsaranta_core_loc}"' in inner:
            return m.group(0)
        return m.group(1) + inner + f'\n        <teleport loc_id="{aphsaranta_core_loc}" price="50000"/>' + "\n    " + m.group(3)
    txt, _ = re.subn(pattern, add_aphs, txt, flags=re.DOTALL)

# Сохраним
out_path = OUT / "npc_teleporter_84_NEW.xml"
out_path.write_text(txt, encoding='utf-8')
print(f"Сохранен {out_path} размер {len(txt)//1024}KB")

# Сразу копируем на место
import shutil
shutil.copy2(out_path, OUT / "npc_teleporter.xml")
print("Скопирован npc_teleporter.xml")
