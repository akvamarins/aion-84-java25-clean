#!/bin/bash
# V10 - принимает путь к любому .pak как аргумент
# usage: ./EXTRACT_ANY_PAK_V10.sh ~/Downloads/aion/Data/Items/Items.pak
# или:   ./EXTRACT_ANY_PAK_V10.sh ~/Downloads/aion/Data/World/World.pak

PAK_PATH="${1:-$HOME/Downloads/aion/Data/Items/Items.pak}"
BASE=$HOME/Documents/Aion8.4-Clean

# Преобразуем путь в путь внутри контейнера
# /Users/viktorszvirblis/Downloads/aion/Data/Items/Items.pak -> /client/Data/Items/Items.pak
# Но проще - смонтируем весь ~/Downloads/aion как /client и будем использовать относительный путь

CLIENT_DIR=$HOME/Downloads/aion
REL_PAK=$(echo "$PAK_PATH" | sed "s|$HOME/Downloads/aion|/client|")

OUT_NAME=$(basename "$PAK_PATH" .pak)
OUT_DIR="$BASE/client_data_full/$OUT_NAME"

echo "=== Пак: $PAK_PATH ==="
echo "Внутри контейнера: $REL_PAK"
echo "Выход: $OUT_DIR"

rm -rf "$OUT_DIR"
mkdir -p "$OUT_DIR"
chmod -R 777 "$OUT_DIR"

docker rm -f aion_pak_temp 2>/dev/null
docker run -d --name aion_pak_temp \
  -v "$BASE":/work \
  -v "$CLIENT_DIR":/client \
  scottyhardy/docker-wine:stable-9.0 sleep 300

docker exec aion_pak_temp bash -c "
  rm -rf /root/.wine/drive_c/tmp/work
  mkdir -p /root/.wine/drive_c/tmp/work
  echo \"Копирую $REL_PAK в C:\\\\\"
  cp \"$REL_PAK\" /root/.wine/drive_c/tmp/input.pak
  cd /root/.wine/drive_c/tmp/
  echo \"Запускаю pak2zip:\"
  wine /work/tools/encdec/pak2zip.exe \"C:\\\\tmp\\\\input.pak\" \"C:\\\\tmp\\\\input.zip\" -v 2>&1 | tail -20
  if [ -f /root/.wine/drive_c/tmp/input.zip ]; then
    apt-get update -qq && apt-get install -y -qq unzip > /dev/null 2>&1 || true
    unzip -o input.zip -d work 2>&1 | tail -10
    echo \"Файлов: \$(find work -type f | wc -l)\"
    cp -rv work/* /work/client_data_full/$OUT_NAME/ 2>&1 | tail -10
  else
    echo \"ZIP не создался!\"
    ls -lh
  fi
  chmod -R 777 /work/client_data_full/$OUT_NAME 2>/dev/null || true
"

echo ""
echo "=== На хосте ==="
echo "Папка: $OUT_DIR"
echo "Всего: $(find "$OUT_DIR" -type f 2>/dev/null | wc -l)"
ls "$OUT_DIR" | head -20

docker rm -f aion_pak_temp
