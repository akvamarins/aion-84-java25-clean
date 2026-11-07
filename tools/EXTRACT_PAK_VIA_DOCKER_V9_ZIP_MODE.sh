#!/bin/bash
# V9 - pak2zip делает ZIP, а не папку! Поэтому Permission denied когда даем папку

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

echo "=== Пробую как ZIP конвертер ==="
docker exec aion_pak_temp bash -c '
  rm -rf /root/.wine/drive_c/tmp/out_full
  rm -f /root/.wine/drive_c/tmp/Items.zip
  mkdir -p /root/.wine/drive_c/tmp/
  cp /client/Data/Items/Items.pak /root/.wine/drive_c/tmp/
  cd /root/.wine/drive_c/tmp/
  echo "1) Пробую: pak2zip.exe Items.pak Items.zip"
  wine /work/tools/encdec/pak2zip.exe "C:\\tmp\\Items.pak" "C:\\tmp\\Items.zip" -v 2>&1 | tail -30
  ls -lh /root/.wine/drive_c/tmp/ | tail -20
  echo ""
  if [ -f /root/.wine/drive_c/tmp/Items.zip ]; then
    echo "ZIP создался! Распаковываю unzip-ом..."
    cd /root/.wine/drive_c/tmp/
    # ставим unzip если нет
    apt-get update -qq && apt-get install -y -qq unzip > /dev/null 2>&1 || true
    unzip -o Items.zip -d out_full 2>&1 | tail -20
    echo "Файлов в out_full: $(find out_full -type f | wc -l)"
    ls out_full | head -20
    echo ""
    echo "Копирую в /work/client_data_full"
    cp -rv out_full/* /work/client_data_full/ 2>&1 | tail -20
  else
    echo "2) Пробую без указания выхода - просто Items.pak"
    rm -rf out_full && mkdir out_full
    wine /work/tools/encdec/pak2zip.exe "C:\\tmp\\Items.pak" 2>&1 | tail -30
    ls -lh | tail -20
  fi
  chmod -R 777 /work/client_data_full 2>/dev/null || true
'

echo ""
echo "=== На хосте ==="
ls -lh "$BASE/client_data_full" | head -30
echo "Всего файлов: $(find "$BASE/client_data_full" -type f | wc -l)"
find "$BASE/client_data_full" -type f | head -20

docker rm -f aion_pak_temp
