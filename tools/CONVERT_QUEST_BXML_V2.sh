#!/bin/bash
# CONVERT_QUEST_BXML_V2.sh - конвертит Quest/*.xml bxml -> xml через xml.exe

BASE=$HOME/Documents/Aion8.4-Clean
mkdir -p "$BASE/client_data_bxml_converted/Quest"
chmod -R 777 "$BASE"

docker rm -f aion_bxml_q 2>/dev/null
docker run -d --name aion_bxml_q -v "$BASE":/work scottyhardy/docker-wine:stable-9.0 sleep 600
sleep 3

docker exec aion_bxml_q bash -c '
  mkdir -p /root/.wine/drive_c/tmp
  rm -rf /root/.wine/drive_c/tmp/*
  echo "=== Конвертирую Quest/*.xml ==="
  for f in /work/client_data_full_all/Quest/*.xml; do
    base=$(basename "$f")
    cp "$f" "/root/.wine/drive_c/tmp/$base.bxml"
    wine /work/tools/encdec/xml.exe "C:\\tmp\\${base}.bxml" "C:\\tmp\\${base}" > /dev/null 2>&1
  done
  ls /root/.wine/drive_c/tmp/ | wc -l
  echo "Скопировано:"
  ls -lh /root/.wine/drive_c/tmp/

  mkdir -p /work/client_data_bxml_converted/Quest
  cp /root/.wine/drive_c/tmp/*.xml /work/client_data_bxml_converted/Quest/ 2>/dev/null || true
  ls /work/client_data_bxml_converted/Quest/ | wc -l
'

echo ""
echo "=== Проверяю на хосте ==="
ls ~/Documents/Aion8.4-Clean/client_data_bxml_converted/Quest/
echo ""
head -c 2000 ~/Documents/Aion8.4-Clean/client_data_bxml_converted/Quest/quest.xml 2>&1 || head -c 2000 ~/Documents/Aion8.4-Clean/client_data_bxml_converted/Quest/WorldId.xml 2>&1

docker rm -f aion_bxml_q
