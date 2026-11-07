#!/usr/bin/env python3
import pathlib, shutil
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
OUT = BASE / "AL-Game/data/static_data"
# copy
shutil.copy2(OUT / "world_maps_84_NEW.xml", OUT / "world_maps.xml")
shutil.copy2(OUT / "teleport_location_84_NEW.xml", OUT / "teleport_location.xml")
print("Скопированы world_maps.xml и teleport_location.xml")

# Проверим geodata
geo_dir = BASE / "AL-Game/data/geo"
files = list(geo_dir.glob("*.geo"))
print(f"Geo файлов: {len(files)}")
for wid in [302760000, 302761000, 800090000, 400080000, 302550000, 302430000, 302660000]:
    f = geo_dir / f"{wid}.geo"
    print(f"{wid}.geo exists = {f.exists()} size={f.stat().st_size/1024:.1f}KB" if f.exists() else f"{wid}.geo MISSING")

# Спавны New -> проверить
spawn_new = OUT / "spawns/New"
print(f"\nСпавнов в New: {len(list(spawn_new.glob('*.xml')))}")
# Копируем их в spawns если там нет
spawn_main = OUT / "spawns"
for xml in spawn_new.glob("*.xml"):
    dest = spawn_main / xml.name
    if not dest.exists():
        shutil.copy2(xml, dest)
        print(f"Скопирован spawn {xml.name} -> spawns/")
    else:
        print(f"Spawn {xml.name} уже есть в основном, оставляю в New/")
