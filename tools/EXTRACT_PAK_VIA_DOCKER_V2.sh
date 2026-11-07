#!/bin/bash
# v2 - фикс путей для Wine (Z:\)

BASE=~/Documents/Aion8.4-Clean
CLIENT=~/Downloads/aion

mkdir -p $BASE/client_data/Items $BASE/client_data/Npcs $BASE/client_data/Skills

echo "=== 1. Items.pak ==="
docker run --rm \
  -v $BASE:/work \
  -v $CLIENT:/client \
  scottyhardy/docker-wine:stable-9.0 bash -c "
    mkdir -p /work/client_data/Items &&
    cd /work/tools/encdec &&
    wine pak2zip.exe Z:\\\\client\\\\Data\\\\Items\\\\Items.pak -o Z:\\\\work\\\\client_data\\\\Items -v &&
    echo '--- LS Items ---' && ls -lh /work/client_data/Items | head -20
  "

echo ""
echo "=== 2. Npcs.pak ==="
docker run --rm \
  -v $BASE:/work \
  -v $CLIENT:/client \
  scottyhardy/docker-wine:stable-9.0 bash -c "
    mkdir -p /work/client_data/Npcs &&
    cd /work/tools/encdec &&
    wine pak2zip.exe Z:\\\\client\\\\Data\\\\Npcs\\\\Npcs.pak -o Z:\\\\work\\\\client_data\\\\Npcs -v &&
    ls /work/client_data/Npcs | wc -l
  "

echo ""
echo "=== 3. Проверка на Маке ==="
ls -lh ~/Documents/Aion8.4-Clean/client_data/Items | head -20
echo "Всего файлов в Items: $(find ~/Documents/Aion8.4-Clean/client_data/Items -type f | wc -l)"
