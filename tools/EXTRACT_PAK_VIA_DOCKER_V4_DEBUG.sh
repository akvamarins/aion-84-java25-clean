#!/bin/bash
# v4 - дебаг, ищем куда реально распаковывает

BASE=~/Documents/Aion8.4-Clean
CLIENT=~/Downloads/aion

docker rm -f aion_pak_temp 2>/dev/null
docker run -d --name aion_pak_temp \
  -v $BASE:/work \
  -v $CLIENT:/client \
  scottyhardy/docker-wine:stable-9.0 sleep 300

echo "=== Распаковываю и ищу куда упало ==="
docker exec aion_pak_temp bash -c "
  rm -rf /tmp/out && mkdir -p /tmp/out/Items &&
  cd /work/tools/encdec &&
  echo '--- Запускаю pak2zip ---' &&
  wine pak2zip.exe Z:\\\\client\\\\Data\\\\Items\\\\Items.pak -o Z:\\\\tmp\\\\out\\\\Items -v 2>&1 | tail -20
  echo ''
  echo '--- Что в /tmp/out/Items ? ---' && ls -lh /tmp/out/Items | head -30
  echo ''
  echo '--- Что в /tmp/out ? ---' && ls -R /tmp/out | head -50
  echo ''
  echo '--- Что в /work/tools/encdec ? (может туда упало) ---' && ls -lh /work/tools/encdec | tail -20
  echo ''
  echo '--- Ищу client_items.xml по всему контейнеру ---' && find /tmp -name 'client_items.xml' 2>/dev/null | head -5
"

echo ""
echo "=== Копирую все что нашлось в /tmp/out ==="
docker cp aion_pak_temp:/tmp/out $BASE/client_data_full
ls -lh $BASE/client_data_full/Items | head -20
echo "Всего: $(find $BASE/client_data_full -type f | wc -l)"

docker rm -f aion_pak_temp
