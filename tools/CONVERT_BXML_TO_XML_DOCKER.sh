#!/bin/bash
# CONVERT_BXML_TO_XML_DOCKER.sh - конвертит все .xml которые на самом деле bxml через xml.exe

BASE=$HOME/Documents/Aion8.4-Clean
CLIENT_ALL=$BASE/client_data_full_all
OUT_BXML_XML=$BASE/client_data_bxml_converted

mkdir -p "$OUT_BXML_XML"
chmod -R 777 "$OUT_BXML_XML" "$BASE"

docker rm -f aion_bxml 2>/dev/null
docker run -d --name aion_bxml \
  -v "$BASE":/work \
  scottyhardy/docker-wine:stable-9.0 sleep 300

echo "=== Конвертирую BXML -> XML через xml.exe ==="
docker exec aion_bxml bash -c '
  cd /work/tools/encdec
  find /work/client_data_full_all -name "*.xml" -type f | head -20
  echo ""
  echo "Пробую конверт WorldId.xml:"
  cp /work/client_data_full_all/World/WorldId.xml /tmp/WorldId.xml
  wine xml.exe /tmp/WorldId.xml 2>&1
  ls -lh /tmp/*.xml 2>/dev/null || ls -lh /tmp/
  echo ""
  echo "Если создался WorldId.xml.xml или .txt - смотрим:"
  cat /tmp/WorldId.xml 2>&1 | head -100 || true
'

# Попробуем другой способ - xml.exe часто делает файл рядом с исходным с расширением .xml.xml или переписывает
docker exec aion_bxml bash -c '
  cd /work/tools/encdec
  # Копируем один файл в C:\tmp и конвертим
  cp /work/client_data_full_all/World/WorldId.xml /root/.wine/drive_c/tmp/WorldId.xml
  cd /root/.wine/drive_c/tmp/
  wine /work/tools/encdec/xml.exe "C:\\tmp\\WorldId.xml" 2>&1
  ls -lh
  echo "--- содержимое ---"
  head -50 WorldId.xml 2>&1 || head -50 WorldId.xml.xml 2>&1 || ls
'

docker rm -f aion_bxml
