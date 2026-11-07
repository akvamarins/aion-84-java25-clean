#!/bin/bash
# V7 - фикс Permission denied на Маке, распаковка в /tmp + cp в /work

BASE=$HOME/Documents/Aion8.4-Clean
CLIENT=$HOME/Downloads/aion

echo "=== Чищу и делаю папку доступной ==="
rm -rf "$BASE/client_data_full"
mkdir -p "$BASE/client_data_full"
chmod -R 777 "$BASE/client_data_full"

docker rm -f aion_pak_temp 2>/dev/null
docker run -d --name aion_pak_temp \
  -v "$BASE":/work \
  -v "$CLIENT":/client \
  scottyhardy/docker-wine:stable-9.0 sleep 300

echo "=== Распаковываю в /tmp, потом копирую в /work ==="
docker exec aion_pak_temp bash -c '
  rm -rf /tmp/out_full && mkdir -p /tmp/out_full &&
  cd /work/tools/encdec &&
  rm -f ./-o &&
  echo "Запускаю:" &&
  echo "wine pak2zip.exe Z:/client/Data/Items/Items.pak Z:/tmp/out_full -v" &&
  wine pak2zip.exe "Z:/client/Data/Items/Items.pak" "Z:/tmp/out_full" -v 2>&1 | tail -50
  echo "" &&
  echo "--- Что в /tmp/out_full ? ---" &&
  ls -lh /tmp/out_full | head -30 &&
  echo "Файлов: $(find /tmp/out_full -type f | wc -l)" &&
  echo "" &&
  echo "--- Копирую в /work/client_data_full ---" &&
  cp -rv /tmp/out_full/* /work/client_data_full/ 2>&1 | tail -20 &&
  chmod -R 777 /work/client_data_full 2>/dev/null || true &&
  echo "" &&
  echo "В /work/client_data_full теперь:" &&
  ls -lh /work/client_data_full | head -20
'

echo ""
echo "=== Проверяю на хосте (Mac) ==="
ls -lh "$BASE/client_data_full" | head -30
echo "Всего файлов: $(find "$BASE/client_data_full" -type f | wc -l)"
find "$BASE/client_data_full" -name "*.xml" | head -10
find "$BASE/client_data_full" -name "*.dds" | head -5

docker rm -f aion_pak_temp
