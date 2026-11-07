#!/bin/bash
# V6 - сохраняет напрямую в /work, без docker cp, 100% сохраняет

BASE=$HOME/Documents/Aion8.4-Clean
CLIENT=$HOME/Downloads/aion

echo "=== Чищу ==="
rm -rf "$BASE/client_data_full"
mkdir -p "$BASE/client_data_full"

docker rm -f aion_pak_temp 2>/dev/null
docker run -d --name aion_pak_temp \
  -v "$BASE":/work \
  -v "$CLIENT":/client \
  scottyhardy/docker-wine:stable-9.0 sleep 300

echo "=== Распаковываю прямо в /work/client_data_full (минуя /tmp) ==="
docker exec aion_pak_temp bash -c '
  cd /work/tools/encdec &&
  rm -f ./-o &&
  echo "Pak: /client/Data/Items/Items.pak" &&
  ls -lh "/client/Data/Items/Items.pak" &&
  echo "" &&
  echo "Запуск pak2zip без флага -o:" &&
  wine pak2zip.exe "Z:/client/Data/Items/Items.pak" "Z:/work/client_data_full" -v 2>&1 | tail -50
  echo "" &&
  echo "--- Что получилось в /work/client_data_full ? ---" &&
  ls -lh /work/client_data_full | head -30 &&
  echo "" &&
  find /work/client_data_full -type f | wc -l
'

echo ""
echo "=== Проверяю на хосте (Mac) ==="
ls -lh "$BASE/client_data_full" | head -30
echo "Всего файлов: $(find "$BASE/client_data_full" -type f | wc -l)"
echo ""
echo "Ищу xml:"
find "$BASE/client_data_full" -name "*.xml" | head -10

docker rm -f aion_pak_temp
