#!/usr/bin/env python3
"""
CONVERT_84_WORLD.py - делает настоящий 8.4 мир из client_data_utf8

Что делает:
1. Читает client_data_utf8/World/WorldId.xml (utf-8) - все ID миров 8.4
2. Читает старый AL-Game/data/static_data/world_maps.xml - чтобы сохранить имена и флаги
3. Генерит новый world_maps.xml с всеми не-Deleted мирами из WorldId.xml + старые
4. Читает client_data_utf8/World/client_direct_portal.xml - прямые порталы 8.4
5. Генерит teleport_location.xml + добавляет новые телепорты для Stella, Prometun, Beninerk
6. Парсит client_data_utf8/World/client_world_*.xml для спавнов (опционально)

Запуск: python3 CONVERT_84_WORLD.py
"""
import os, re, xml.etree.ElementTree as ET
from pathlib import Path

BASE = Path.home() / "Documents/Aion8.4-Clean"
CLIENT_UTF8 = BASE / "client_data_utf8/World"
CLIENT_BXML = BASE / "client_data_bxml_converted/World"
OLD_WORLD_MAPS = BASE / "AL-Game/data/static_data/world_maps.xml"
OLD_TELEPORT = BASE / "AL-Game/data/static_data/teleport/teleport_location.xml"
OUT_DIR = BASE / "AL-Game/data/static_data"

def read_xml_auto(path):
    """читает utf-16 или utf-8"""
    data = Path(path).read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        text = data.decode('utf-16')
    else:
        try:
            text = data.decode('utf-8')
        except:
            text = data.decode('utf-16', errors='ignore')
    # убрать BOM
    if text.startswith('\ufeff'):
        text = text[1:]
    # убрать первые ?? если есть
    text = text.lstrip('\x00')
    if text.startswith('??'):
        text = text[2:]
    return text

def parse_worldid():
    # пробуем utf8 сначала, потом bxml
    for base in [CLIENT_UTF8, CLIENT_BXML]:
        p = base / "WorldId.xml"
        if p.exists():
            text = read_xml_auto(p)
            # парсим регуляркой id и name и Deleted
            worlds = {}
            for m in re.finditer(r'<data\s+([^>]+)>([^<]+)</data>', text):
                attrs = m.group(1)
                name = m.group(2).strip()
                id_match = re.search(r'id="(\d+)"', attrs)
                if not id_match:
                    continue
                wid = int(id_match.group(1))
                deleted = 'Deleted="TRUE"' in attrs
                worlds[wid] = {"name": name, "deleted": deleted, "attrs": attrs}
            print(f"WorldId.xml из {base}: найдено {len(worlds)} миров, из них активных {sum(1 for w in worlds.values() if not w['deleted'])}")
            return worlds
    print("WorldId.xml не найден!")
    return {}

def parse_old_world_maps():
    old = {}
    if not OLD_WORLD_MAPS.exists():
        print("Старый world_maps.xml не найден")
        return old
    text = OLD_WORLD_MAPS.read_text(encoding='utf-8', errors='ignore')
    for m in re.finditer(r'<map\s+id="(\d+)"\s+name="([^"]+)"([^>]*)/>', text):
        wid = int(m.group(1))
        name = m.group(2)
        extra = m.group(3)
        old[wid] = {"name": name, "extra": extra}
    print(f"Старый world_maps.xml: {len(old)} карт")
    return old

def generate_world_maps(new_worlds, old_maps):
    # Маппинг внутренних имен -> красивых имен из старого файла и из известных 8.4
    known_names = {
        "IDF7_Weapon": "Prometun's Workshop (normal)",
        "IDF7_Weapon_H": "Prometun's Workshop (difficult)",
        "IDLDF8_Lab": "Stella Development Laboratory (normal)",
        "IDLDF8_Lab_E": "Stella Development Laboratory (easy)",
        "IDLDF8_Lab_H": "Stella Development Laboratory (hard)",
        "IDF8_House": "Beninerk's Manor (normal)",
        "IDF8_House_E": "Beninerk's Manor (easy)",
        "IDAphsar": "Aphsaranta (Eye)",
        "IDAphsar_N": "Aphsaranta (Normal)",
        "IDF8_Dragon_Altar": "Dragon Altar",
        "IDF8_Dragon_Altar_E": "Dragon Altar (easy)",
        "IDF8_Dragon_Altar_s": "Dragon Altar (solo)",
        "IDF8_Mission01": "Rega Headquarters",
        "IDF8_Mission02": "Vishaka's Hideout",
        "IDF8_Mission03": "Secret NK Institute",
        "IDF8_Mission04": "Shadow of Suffering",
        "IDF8_House_s": "Beninerk Manor (solo)",
        "IDCubic": "Kubrinerk's Cube Lab",
        "IDUnderpass": "Stella Corridor",
        "IDEvent_Solo": "Kumuki Hideout",
        "IDEvent_Solo2": "Kumuki Hideout II",
        "IDBattle_Change": "Illumiel",
        "IDWaterworld": "Sealed Danuar Reliquary",
    }
    # Собираем все id которые должны быть в новом файле
    all_ids = set(old_maps.keys()) | set(w for w, d in new_worlds.items() if not d['deleted'])
    print(f"Всего уникальных миров для нового world_maps: {len(all_ids)}")

    lines = []
    lines.append('<?xml version="1.0" encoding="UTF-8"?>')
    lines.append('<!-- Generated from 8.4 WorldId.xml + old world_maps.xml at 2020-07-18 + 8.4 client -->')
    lines.append('<world_maps xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="world_maps.xsd">')
    # Сортируем по id
    for wid in sorted(all_ids):
        if wid in old_maps:
            # берем старый entry как есть, но обновляем из нового если надо
            name = old_maps[wid]["name"]
            extra = old_maps[wid]["extra"]
            # если имя placeholder типа IDLDF8_Lab_H - заменяем на красивое
            internal = new_worlds.get(wid, {}).get("name", "")
            if name.startswith("ID") and internal in known_names:
                name = known_names[internal]
            elif internal in known_names:
                # если старое имя было TODO, заменяем
                if "TODO" in extra or name == internal:
                    name = known_names[internal]
            lines.append(f'    <map id="{wid}" name="{name}"{extra}/>')
        else:
            # новый мир которого не было в старом
            info = new_worlds.get(wid, {})
            internal = info.get("name", f"World_{wid}")
            pretty = known_names.get(internal, internal)
            # определяем тип по id
            if 300000000 <= wid < 400000000:
                # инстанс
                lines.append(f'    <map id="{wid}" name="{pretty}" instance="true" death_level="0" water_level="16" world_size="1024" flags="BIND RECALL GLIDE FLY_RIDE PVP DUEL_SAME_RACE"/>')
            elif wid < 300000000:
                # поле
                lines.append(f'    <map id="{wid}" name="{pretty}" death_level="0" water_level="16" world_type="BALAUREA" world_size="3072" flags="BIND RECALL GLIDE RIDE FLY_RIDE PVP DUEL_SAME_RACE"/>')
            else:
                lines.append(f'    <map id="{wid}" name="{pretty}" instance="true" death_level="0" water_level="16" world_size="1024" flags="GLIDE PVP DUEL_SAME_RACE"/>')

    lines.append('</world_maps>')
    out_path = OUT_DIR / "world_maps_84_NEW.xml"
    out_path.write_text("\n".join(lines), encoding='utf-8')
    print(f"Новый world_maps сохранен в {out_path} ({len(lines)} строк)")

    # Также сразу проверим какие новые id добавились
    new_only = [wid for wid in all_ids if wid not in old_maps]
    print(f"Новых миров которых не было в старом файле: {len(new_only)}")
    for wid in sorted(new_only)[:20]:
        print(f"  {wid} = {new_worlds.get(wid, {}).get('name')}")

def parse_direct_portal():
    for base in [CLIENT_UTF8, CLIENT_BXML]:
        p = base / "client_direct_portal.xml"
        if p.exists():
            text = read_xml_auto(p)
            print(f"client_direct_portal.xml из {base}: {len(text)} chars")
            print(text[:500])
            return text
    print("client_direct_portal.xml не найден")
    return ""

if __name__ == "__main__":
    worlds = parse_worldid()
    old = parse_old_world_maps()
    if worlds:
        generate_world_maps(worlds, old)
    portals = parse_direct_portal()
    print("\nГотово. Следующий шаг - сгенерить teleport_location.xml из direct_portal + client_world_*")
