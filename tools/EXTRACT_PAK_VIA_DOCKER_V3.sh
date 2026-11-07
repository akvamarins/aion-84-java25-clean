#!/bin/bash
# v3 - через docker cp, без зависимости от File Sharing

BASE=~/Documents/Aion8.4-Clean
CLIENT=~/Downloads/aion

rm -rf $BASE/client_data
mkdir -p $BASE/client_data

echo "=== Запускаю временный контейнер ==="
docker rm -f aion_pak_temp 2>/dev/null
docker run -d --name aion_pak_temp \
  -v $BASE:/work \
  -v $CLIENT:/client \
  scottyhardy/docker-wine:stable-9.0 sleep 300

echo "=== Распаковываю Items.pak в /tmp внутри контейнера ==="
docker exec aion_pak_temp bash -c "
  mkdir -p /tmp/out/Items &&
  cd /work/tools/encdec &&
  wine pak2zip.exe Z:\\\\client\\\\Data\\\\Items\\\\Items.pak -o Z:\\\\tmp\\\\out\\\\Items -v
"

echo "=== Копирую из контейнера на Мак через docker cp ==="
docker cp aion_pak_temp:/tmp/out/Items $BASE/client_data/

echo "=== Проверка ==="
ls -lh $BASE/client_data/Items | head -20
echo "Всего файлов: $(find $BASE/client_data/Items -type f | wc -l)"

echo ""
echo "=== То же для Npcs.pak ==="
docker exec aion_pak_temp bash -c "
  mkdir -p /tmp/out/Npcs &&
  cd /work/tools/encdec &&
  wine pak2zip.exe Z:\\\\client\\\\Data\\\\Npcs\\\\Npcs.pak -o Z:\\\\tmp\\\\out\\\\Npcs -v
"
docker cp aion_pak_temp:/tmp/out/Npcs $BASE/client_data/
echo "Npcs файлов: $(find $BASE/client_data/Npcs -type f | wc -l)"

echo ""
echo "=== Чищу контейнер ==="
docker rm -f aion_pak_temp

echo "=== ГОТОВО ==="
ls -lh $BASE/client_data/
