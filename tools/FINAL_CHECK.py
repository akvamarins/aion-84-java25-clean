#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
AL = BASE / "AL-Game"
# Проверим ключевые файлы
checks = [
    AL / "data/static_data/world_maps.xml",
    AL / "data/static_data/teleport_location.xml",
    AL / "data/static_data/npc_teleporter.xml",
    AL / "data/geo/302760000.geo",
    AL / "data/geo/800090000.geo",
    AL / "data/static_data/spawns/302550000.xml",
    AL / "data/static_data/spawns/302430000.xml",
]
for p in checks:
    print(f"{p.name}: {'OK ' + str(p.stat().st_size//1024)+'KB' if p.exists() else 'MISSING'}")

# Проверим world_maps количество
import xml.etree.ElementTree as ET
wm = AL / "data/static_data/world_maps.xml"
txt = wm.read_text(encoding='utf-8', errors='ignore')
import re
cnt = len(re.findall(r'<map', txt))
print(f"\nworld_maps.xml содержит {cnt} <map> записей")

# Проверим teleport_location
tele = AL / "data/static_data/teleport_location.xml"
cnt2 = len(re.findall(r'loc_id', tele.read_text(encoding='utf-8', errors='ignore')))
print(f"teleport_location.xml содержит {cnt2} loc_id")

# Проверим DB
print("\n--- Проверка DB 8.4 ---")
# попробуем подключиться через docker mysql как в UPGRADE скрипте
