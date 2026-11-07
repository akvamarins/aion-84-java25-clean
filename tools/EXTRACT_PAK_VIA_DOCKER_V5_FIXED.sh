#!/bin/bash
# V5 FIXED - без флага -o, чистит мусор от V4

BASE=$HOME/Documents/Aion8.4-Clean
CLIENT=$HOME/Downloads/aion

echo "=== Чищу мусор от V4 ==="
rm -f "$BASE/tools/encdec/-o"
rm -rf "$BASE/client_data_full"

docker rm -f aion_pak_temp 2>/dev/null
docker run -d --name aion_pak_temp \
  -v "$BASE":/work \
  -v "$CLIENT":/client \
  scottyhardy/docker-wine:stable-9.0 sleep 300

echo "=== Распаковываю Items.pak (без флага -o) ==="
docker exec aion_pak_temp bash -c '
  rm -rf /tmp/out && mkdir -p /tmp/out/Items &&
  cd /work/tools/encdec &&
  echo "--- Запускаю pak2zip правильно ---" &&
  wine pak2zip.exe "Z:/client/Data/Items/Items.pak" "Z:/tmp/out/Items" -v 2>&1 | tail -30
  echo ""
  echo "--- Что в /tmp/out/Items ? ---" && ls -lh /tmp/out/Items | head -30
  echo ""
  echo "--- Ищу client_items.xml ---" && find /tmp/out -name "client_items.xml" 2>/dev/null | head -5
'

echo ""
echo "=== Копирую результат ==="
docker cp aion_pak_temp:/tmp/out/Items "$BASE/client_data_full"
ls -lh "$BASE/client_data_full" | head -20
echo "Всего файлов: $(find "$BASE/client_data_full" -type f | wc -l)"

docker rm -f aion_pak_temp
echo "Готово. Смотри $BASE/client_data_full/client_items.xml"
