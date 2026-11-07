#!/bin/bash
# Распаковка .pak файлов 8.4 через Docker + Wine + pak2zip.exe
# Работает без Parallels и без brew

BASE=~/Documents/Aion8.4-Clean
CLIENT=~/Downloads/aion
OUT=$BASE/client_data

mkdir -p $OUT/Items $OUT/Npcs $OUT/Skills $OUT/europe_Items $OUT/europe_Npcs

echo "=== Распаковываю Items.pak ==="
docker run --rm \
  -v $BASE:/work \
  -v $CLIENT:/client \
  scottyhardy/docker-wine:stable-9.0 bash -c "cd /work/tools/encdec && wine pak2zip.exe /client/Data/Items/Items.pak -o /work/client_data/Items -v"

echo "=== Распаковываю Npcs.pak ==="
docker run --rm \
  -v $BASE:/work \
  -v $CLIENT:/client \
  scottyhardy/docker-wine:stable-9.0 bash -c "cd /work/tools/encdec && wine pak2zip.exe /client/Data/Npcs/Npcs.pak -o /work/client_data/Npcs -v"

echo "=== Распаковываю skills.pak ==="
docker run --rm \
  -v $BASE:/work \
  -v $CLIENT:/client \
  scottyhardy/docker-wine:stable-9.0 bash -c "cd /work/tools/encdec && wine pak2zip.exe /client/Data/skills/skills.pak -o /work/client_data/Skills -v"

echo "=== Распаковываю europe Items ==="
docker run --rm \
  -v $BASE:/work \
  -v $CLIENT:/client \
  scottyhardy/docker-wine:stable-9.0 bash -c "cd /work/tools/encdec && wine pak2zip.exe /client/Data/europe/Items/Items.pak -o /work/client_data/europe_Items -v"

echo "=== Готово ==="
ls -lh $OUT/*/* | head -30
echo "Всего xml в Items: $(find $OUT/Items -name '*.xml' | wc -l)"
echo "Всего xml в Npcs: $(find $OUT/Npcs -name '*.xml' | wc -l)"
