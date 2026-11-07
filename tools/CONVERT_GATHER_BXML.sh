#!/bin/bash
BASE=$HOME/Documents/Aion8.4-Clean
mkdir -p "$BASE/client_data_bxml_converted/Gather"
chmod -R 777 "$BASE"
docker rm -f aion_bxml_gather 2>/dev/null
docker run -d --name aion_bxml_gather -v "$BASE":/work scottyhardy/docker-wine:stable-9.0 sleep 600
sleep 3
docker exec aion_bxml_gather bash -c '
  mkdir -p /root/.wine/drive_c/tmp
  rm -rf /root/.wine/drive_c/tmp/*
  for f in /work/client_data_full_all/Gather/*.xml; do
    [ -e "$f" ] || continue
    base=$(basename "$f")
    cp "$f" "/root/.wine/drive_c/tmp/$base.bxml"
    wine /work/tools/encdec/xml.exe "C:\\tmp\\${base}.bxml" "C:\\tmp\\${base}" > /dev/null 2>&1
  done
  mkdir -p /work/client_data_bxml_converted/Gather
  cp /root/.wine/drive_c/tmp/*.xml /work/client_data_bxml_converted/Gather/ 2>/dev/null || true
  ls -lh /work/client_data_bxml_converted/Gather/
'
docker rm -f aion_bxml_gather
ls ~/Documents/Aion8.4-Clean/client_data_bxml_converted/Gather/
