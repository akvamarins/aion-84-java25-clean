#!/bin/bash
# V8 - обход через C: диск wine, Z: в этом образе read-only

BASE=$HOME/Documents/Aion8.4-Clean
CLIENT=$HOME/Downloads/aion

echo "=== Чищу ==="
rm -rf "$BASE/client_data_full"
mkdir -p "$BASE/client_data_full"
chmod -R 777 "$BASE/client_data_full"

docker rm -f aion_pak_temp 2>/dev/null
docker run -d --name aion_pak_temp \
  -v "$BASE":/work \
  -v "$CLIENT":/client \
  scottyhardy/docker-wine:stable-9.0 sleep 300

echo "=== Распаковываю через C: диск wine ==="
docker exec aion_pak_temp bash -c '
  set -x
  # Чистим wine C:
  rm -rf /root/.wine/drive_c/tmp/out_full
  mkdir -p /root/.wine/drive_c/tmp/out_full
  # Копируем пак в C: (там wine 100% пишет)
  cp /client/Data/Items/Items.pak /root/.wine/drive_c/tmp/
  ls -lh /root/.wine/drive_c/tmp/
  cd /root/.wine/drive_c/tmp/
  echo ""
  echo "Запускаю pak2zip через C: диск:"
  # Запускаем из папки с dll-ками, но указываем полный путь к exe через /work
  wine /work/tools/encdec/pak2zip.exe "C:\\tmp\\Items.pak" "C:\\tmp\\out_full" -v 2>&1 | tail -100
  echo ""
  echo "--- Что в C:/tmp/out_full ? ---"
  ls -lh /root/.wine/drive_c/tmp/out_full | head -40
  echo "Файлов: $(find /root/.wine/drive_c/tmp/out_full -type f | wc -l)"
  echo ""
  echo "--- Копирую в /work/client_data_full ---"
  cp -rv /root/.wine/drive_c/tmp/out_full/* /work/client_data_full/ 2>&1 | tail -30
  chmod -R 777 /work/client_data_full 2>/dev/null || true
'

echo ""
echo "=== Проверяю на хосте (Mac) ==="
ls -lh "$BASE/client_data_full" | head -30
echo "Всего файлов: $(find "$BASE/client_data_full" -type f | wc -l)"
find "$BASE/client_data_full" -maxdepth 2 -type f | head -20

docker rm -f aion_pak_temp
