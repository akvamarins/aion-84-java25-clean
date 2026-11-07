#!/usr/bin/env python3
import pathlib, re, shutil
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data"
# восстановим из гит? Проверим есть ли бэкап
# попробуем найти оригинальный файл из репозитория AL 8.0
# Если нет, сгенерим новый файл с нуля на основе текущего но с правильным форматом

path = BASE / "npc_teleporter.xml"
txt = path.read_text(encoding='utf-8')

# Удалим неправильный блок <npc_teleporter npc_id="831331"> если есть
txt = re.sub(r'<npc_teleporter npc_id="831331".*?</npc_teleporter>', '', txt, flags=re.DOTALL)
# Также удалим <npc_teleporter> в конце если он без шаблона
txt = re.sub(r'<npc_teleporter[^>]*>.*?</npc_teleporter>\s*</npc_teleporters>', '</npc_teleporter>', txt, flags=re.DOTALL)

# Если файл теперь без закрывающего тега, добавим
if not txt.strip().endswith('</npc_teleporter>'):
    if '</npc_teleporter>' not in txt[-200:]:
        txt = txt.strip() + "\n</npc_teleporter>"

# Теперь добавим правильные шаблоны для 8.4
# Найдем max teleportId
max_tid = 0
for m in re.finditer(r'teleportId="(\d+)"', txt):
    max_tid = max(max_tid, int(m.group(1)))
print(f"max teleportId = {max_tid}")

# Соберем новые loc_id
tele_txt = (BASE / "teleport_location.xml").read_text(encoding='utf-8')
new_locs = []
for m in re.finditer(r'loc_id="(\d+)"', tele_txt):
    lid = int(m.group(1))
    if lid >= 893:
        new_locs.append(lid)
new_locs = sorted(set(new_locs))
print(f"new locs: {new_locs}")

# Создадим шаблон для Aphsaranta hub NPC 831331 и 831332 и т.д.
new_block = f'''
    <teleporter_template npc_ids="831331 831332 831333 831334" teleportId="{max_tid+1}">
        <locations>
'''
for lid in new_locs:
    new_block += f'            <telelocation loc_id="{lid}" price="10000" pricePvp="10000" type="REGULAR"/>\n'
new_block += '        </locations>\n    </teleporter_template>\n'

# Также добавим Aphsaranta core в основные телепортеры Sanctum/Pandaemonium
# Найдем шаблоны для 203725? В этом файле npc_ids 203726 и т.д. - это Sanctum?
# 203726 это вроде Sanctum teleporter? Да, в оригинале 203725 is Sanctum
# Найдем все шаблоны и добавим core loc если его нет

# core loc = 905 (Ab1_core_01)
core_loc = 905
if core_loc in new_locs:
    # добавим к нескольким основным npc_ids
    main_npcs = ["203725", "203726", "203194", "204191", "203679", "204514", "204724"]
    for npc in main_npcs:
        pattern = rf'(<teleporter_template npc_ids="[^"]*{npc}[^"]*"[^>]*>.*?<locations>)(.*?)(</locations>)'
        def add_core(m):
            inner = m.group(2)
            if f'loc_id="{core_loc}"' in inner:
                return m.group(0)
            return m.group(1) + inner + f'\n            <telelocation loc_id="{core_loc}" price="50000" pricePvp="50000" type="REGULAR"/>' + "\n        " + m.group(3)
        txt, n = re.subn(pattern, add_core, txt, flags=re.DOTALL)
        if n>0:
            print(f"Добавлен core {core_loc} к NPC {npc}: {n}")

# Вставим новый блок перед закрывающим тегом
txt = txt.replace("</npc_teleporter>", new_block + "</npc_teleporter>")

out = BASE / "npc_teleporter.xml"
out.write_text(txt, encoding='utf-8')
print(f"Сохранен {out} {len(txt)//1024}KB")
