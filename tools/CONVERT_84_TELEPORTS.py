#!/usr/bin/env python3
"""
CONVERT_84_TELEPORTS.py - генерит телепорты и спавны для 8.4 новых миров
"""
import re, pathlib, xml.etree.ElementTree as ET
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/World"
OUT_STATIC = BASE / "AL-Game/data/static_data"
SPAWN_DIR = OUT_STATIC / "spawns" / "New"

def read_auto(p):
    data = p.read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        return data.decode('utf-16')
    try:
        return data.decode('utf-8')
    except:
        return data.decode('utf-16', errors='ignore')

# 29 новых миров из прошлого запуска
new_worlds = {
    301120000: "IDKamar",
    301310000: "IDLDF5_Fortress_Re",
    301650000: "IDDreadgion_04",
    302350000: "IDEternity_War",
    302760000: "IDAphsar",
    302761000: "IDAphsar_N",
    302770000: "IDDungeon_Run",
    302780000: "IDLegion_Raid",
    302790000: "IDEvent_Legion_02",
    302860000: "IDInfinity_04",
    302870000: "IDdokkaebi",
    302880000: "IDDragon_Twin",
    320162000: "IDCitadel",
    320190000: "IDPogusgame",
    400080000: "Ab1_core_01",
    800090000: "Gab2_01",
    800100000: "Gab2_02",
    800110000: "Gab2_03",
    800120000: "Gab2_04",
    800130000: "GAb2_Sub",
}

# плюс те что уже есть но важны для 8.4
extra_important = {
    302430000: "Prometun Workshop",
    302550000: "Stella Lab",
    302610000: "Stella Easy",
    302630000: "Prometun Hard",
    302660000: "Beninerk Manor",
    302690000: "Beninerk Easy",
}

all_needed = {**new_worlds, **extra_important}

print(f"Всего миров для обработки телепортов: {len(all_needed)}")

# Парсим client_world файлы для координат
centers = {}
for wid, internal in all_needed.items():
    # ищем файл client_world_{lower internal}.xml
    # internal типа IDKamar -> idkamar, Gab2_01 -> gab2_01, Ab1_core_01 -> ab1_core_01
    lower = internal.lower()
    # для Gab2 и Ab1 имена с подчеркиванием
    # пробуем найти файл
    candidates = list(CLIENT.glob(f"*{lower}*.xml"))
    if not candidates:
        # пробуем без ID префикса
        alt = lower.replace("id", "")
        candidates = list(CLIENT.glob(f"*{alt}*.xml"))
    if not candidates:
        print(f"  {wid} {internal}: файл не найден")
        continue
    path = candidates[0]
    txt = read_auto(path)
    # ищем <map_point><x> <y> <z>
    points = re.findall(r'<map_point>\s*<x>([^<]+)</x>\s*<y>([^<]+)</y>\s*<z>([^<]+)</z>', txt)
    if not points:
        # пробуем другой формат <x> без map_point wrapper? уже выше есть points_info
        points = re.findall(r'<points>.*?<x>([^<]+)</x>\s*<y>([^<]+)</y>.*?</points>', txt, re.DOTALL)
    if points:
        # берем среднее
        xs = [float(p[0]) for p in points[:20]]
        ys = [float(p[1]) for p in points[:20]]
        zs = [float(p[2]) if len(p)>2 else 500 for p in points[:20]]
        cx = sum(xs)/len(xs)
        cy = sum(ys)/len(ys)
        cz = sum(zs)/len(zs) if zs else 500
        centers[wid] = (cx, cy, cz)
        print(f"  {wid} {internal} -> {path.name}: center {cx:.1f} {cy:.1f} {cz:.1f} из {len(points)} точек")
    else:
        print(f"  {wid} {internal}: точек не найдено в {path.name}")

# Генерим teleport_location.xml добавку
old_tele = OUT_STATIC / "teleport_location.xml"
old_text = old_tele.read_text(encoding='utf-8', errors='ignore') if old_tele.exists() else ""
# найдем макс loc_id
max_id = 0
for m in re.finditer(r'loc_id="(\d+)"', old_text):
    max_id = max(max_id, int(m.group(1)))
print(f"\nСтарый max loc_id = {max_id}")

new_loc_id = max_id + 1
new_entries = []
for wid, (x,y,z) in centers.items():
    name = all_needed[wid]
    entry = f'    <teleloc_template loc_id="{new_loc_id}" mapid="{wid}" name="{name}" name_id="0" posX="{x:.4f}" posY="{y:.4f}" posZ="{z:.4f}" heading="0"/>'
    new_entries.append(entry)
    new_loc_id += 1

# Также добавляем для миров где нет центра - дефолт 500 500 500
for wid in all_needed:
    if wid not in centers:
        name = all_needed[wid]
        entry = f'    <teleloc_template loc_id="{new_loc_id}" mapid="{wid}" name="{name}" name_id="0" posX="500" posY="500" posZ="500" heading="0"/>'
        new_entries.append(entry)
        new_loc_id += 1

print(f"\nНовые телепорты: {len(new_entries)}")
for e in new_entries:
    print(e)

# Сохраняем новый файл
if old_text:
    # вставляем перед закрывающим тегом
    new_text = old_text.replace("</teleport_location>", "\n".join(new_entries) + "\n</teleport_location>")
    out_path = OUT_STATIC / "teleport_location_84_NEW.xml"
    out_path.write_text(new_text, encoding='utf-8')
    print(f"\nСохранен {out_path}")
else:
    print("Старый teleport_location.xml не найден, создаю новый")
    lines = ['<?xml version="1.0" encoding="UTF-8"?>', '<teleport_location>'] + new_entries + ['</teleport_location>']
    (OUT_STATIC / "teleport_location_84_NEW.xml").write_text("\n".join(lines), encoding='utf-8')

# Генерим спавны
SPAWN_DIR.mkdir(parents=True, exist_ok=True)
for wid in all_needed:
    spawn_file = SPAWN_DIR / f"{wid}.xml"
    if spawn_file.exists():
        print(f"Spawn {wid} уже есть, пропускаю")
        continue
    x,y,z = centers.get(wid, (500,500,500))
    # простой спавн с телепортом NPC 831331 (Aphsaranta teleporter) и обелиском
    content = f'''<?xml version="1.0" encoding="UTF-8"?>
<spawns>
    <!-- 8.4 auto-generated spawn for {all_needed[wid]} ({wid}) -->
    <spawn_map map="{wid}">
        <spawn npc_id="831331" x="{x:.3f}" y="{y:.3f}" z="{z:.3f}" h="0" static="true">
            <ai><walker_id>0</walker_id></ai>
        </spawn>
        <!-- Obelisk -->
        <spawn npc_id="700955" x="{x+5:.3f}" y="{y+5:.3f}" z="{z:.3f}" h="0" static="true"/>
    </spawn_map>
</spawns>
'''
    spawn_file.write_text(content, encoding='utf-8')
    print(f"Создан spawn {spawn_file}")

print("\nГотово. Теперь нужно:")
print("1. cp world_maps_84_NEW.xml -> world_maps.xml")
print("2. cp teleport_location_84_NEW.xml -> teleport_location.xml")
print("3. Проверить спавны в AL-Game/data/static_data/spawns/New/")
