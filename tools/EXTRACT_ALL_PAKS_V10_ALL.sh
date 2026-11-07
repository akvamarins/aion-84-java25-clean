#!/bin/bash
# V10_ALL - за ОДИН запуск докера распаковывает ВСЕ паки из Data/*/*.pak
# без перезапуска по кругу

BASE=$HOME/Documents/Aion8.4-Clean
CLIENT_DIR=$HOME/Downloads/aion
OUT_BASE="$BASE/client_data_full_all"

echo "=== Чищу $OUT_BASE ==="
rm -rf "$OUT_BASE"
mkdir -p "$OUT_BASE"
chmod -R 777 "$OUT_BASE"

docker rm -f aion_pak_temp 2>/dev/null
docker run -d --name aion_pak_temp \
  -v "$BASE":/work \
  -v "$CLIENT_DIR":/client \
  scottyhardy/docker-wine:stable-9.0 sleep 600

echo "=== Запускаю один контейнер и внутри циклом все паки ==="
docker exec aion_pak_temp bash -c '
  apt-get update -qq && apt-get install -y -qq unzip > /dev/null 2>&1 || true
  rm -rf /root/.wine/drive_c/tmp/work_all
  mkdir -p /root/.wine/drive_c/tmp/work_all

  for pak in /client/Data/*/*.pak /client/Data/*/*/*.pak; do
    [ -f "$pak" ] || continue
    name=$(basename "$pak" .pak)
    echo ""
    echo "== Обрабатываю: $pak -> $name =="
    rm -f /root/.wine/drive_c/tmp/input.pak /root/.wine/drive_c/tmp/input.zip
    rm -rf /root/.wine/drive_c/tmp/work
    mkdir -p /root/.wine/drive_c/tmp/work
    cp "$pak" /root/.wine/drive_c/tmp/input.pak
    cd /root/.wine/drive_c/tmp/
    wine /work/tools/encdec/pak2zip.exe "C:\\tmp\\input.pak" "C:\\tmp\\input.zip" 2>&1 | tail -5
    if [ -f input.zip ]; then
      unzip -o -q input.zip -d work
      count=$(find work -type f | wc -l)
      echo "  -> $count файлов"
      mkdir -p "/work/client_data_full_all/$name"
      cp -r work/* "/work/client_data_full_all/$name/" 2>/dev/null || true
    else
      echo "  -> FAIL, zip не создался"
    fi
  done

  echo ""
  echo "=== Итог в /work/client_data_full_all ==="
  ls -1 /work/client_data_full_all | head -30
  echo "Всего папок: $(ls -1 /work/client_data_full_all | wc -l)"
  chmod -R 777 /work/client_data_full_all 2>/dev/null || true
'

echo ""
echo "=== На хосте ==="
ls -1 "$OUT_BASE" | head -30
echo "Всего папок: $(ls -1 "$OUT_BASE" | wc -l)"
echo ""
echo "Пример - что внутри Items:"
ls "$OUT_BASE/Items" 2>/dev/null | head -10
echo "Файлов в Items: $(find "$OUT_BASE/Items" -type f 2>/dev/null | wc -l)"

docker rm -f aion_pak_temp
