#!/bin/bash
BASE=$HOME/Documents/Aion8.4-Clean
mkdir -p "$BASE/client_data_bxml_converted/Npcs"
chmod -R 777 "$BASE"

docker rm -f aion_bxml_npcs 2>/dev/null
docker run -d --name aion_bxml_npcs -v "$BASE":/work scottyhardy/docker-wine:stable-9.0 sleep 600
sleep 3

docker exec aion_bxml_npcs bash -c '
  mkdir -p /root/.wine/drive_c/tmp
  rm -rf /root/.wine/drive_c/tmp/*
  echo "=== Конвертирую Npcs ==="
  for f in /work/client_data_full_all/Npcs/*.xml; do
    [ -e "$f" ] || continue
    base=$(basename "$f")
    cp "$f" "/root/.wine/drive_c/tmp/$base.bxml"
    wine /work/tools/encdec/xml.exe "C:\\tmp\\${base}.bxml" "C:\\tmp\\${base}" > /dev/null 2>&1
  done
  ls /root/.wine/drive_c/tmp/ | wc -l
  mkdir -p /work/client_data_bxml_converted/Npcs
  cp /root/.wine/drive_c/tmp/*.xml /work/client_data_bxml_converted/Npcs/ 2>/dev/null || true
  ls /work/client_data_bxml_converted/Npcs/ | wc -l
  ls -lh /work/client_data_bxml_converted/Npcs/ | head -20
'

ls ~/Documents/Aion8.4-Clean/client_data_bxml_converted/Npcs/
docker rm -f aion_bxml_npcs
