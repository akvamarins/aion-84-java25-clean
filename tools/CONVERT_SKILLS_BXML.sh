#!/bin/bash
BASE=$HOME/Documents/Aion8.4-Clean
mkdir -p "$BASE/client_data_bxml_converted/Skills"
chmod -R 777 "$BASE"

docker rm -f aion_bxml_skills 2>/dev/null
docker run -d --name aion_bxml_skills -v "$BASE":/work scottyhardy/docker-wine:stable-9.0 sleep 600
sleep 3

docker exec aion_bxml_skills bash -c '
  mkdir -p /root/.wine/drive_c/tmp
  rm -rf /root/.wine/drive_c/tmp/*
  echo "=== Конвертирую Skills ==="
  count=0
  for f in /work/client_data_full_all/Skills/*.xml /work/client_data_full_all/Skills/*.pak; do
    [ -e "$f" ] || continue
    base=$(basename "$f")
    cp "$f" "/root/.wine/drive_c/tmp/$base.bxml" 2>/dev/null || cp "$f" "/root/.wine/drive_c/tmp/$base"
    wine /work/tools/encdec/xml.exe "C:\\tmp\\${base}.bxml" "C:\\tmp\\${base}" > /dev/null 2>&1
    count=$((count+1))
  done
  # также из Data/Skills если есть
  for f in /work/client_data_full_all/../Data/Skills/*.xml; do
    [ -e "$f" ] || continue
    base=$(basename "$f")
    cp "$f" "/root/.wine/drive_c/tmp/$base.bxml"
    wine /work/tools/encdec/xml.exe "C:\\tmp\\${base}.bxml" "C:\\tmp\\${base}" > /dev/null 2>&1
  done
  ls /root/.wine/drive_c/tmp/ | wc -l
  mkdir -p /work/client_data_bxml_converted/Skills
  cp /root/.wine/drive_c/tmp/*.xml /work/client_data_bxml_converted/Skills/ 2>/dev/null || true
  ls /work/client_data_bxml_converted/Skills/ | wc -l
  ls -lh /work/client_data_bxml_converted/Skills/ | head -30
'

ls ~/Documents/Aion8.4-Clean/client_data_bxml_converted/Skills/ | head -50
docker rm -f aion_bxml_skills
