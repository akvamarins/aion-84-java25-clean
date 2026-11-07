#!/bin/bash
# V2 - фиксит путь /tmp и аргументы xml.exe

BASE=$HOME/Documents/Aion8.4-Clean
mkdir -p "$BASE/client_data_bxml_converted"
chmod -R 777 "$BASE"

docker rm -f aion_bxml 2>/dev/null
docker run -d --name aion_bxml -v "$BASE":/work scottyhardy/docker-wine:stable-9.0 sleep 600
sleep 3

docker exec aion_bxml bash -c '
  mkdir -p /root/.wine/drive_c/tmp
  rm -rf /root/.wine/drive_c/tmp/*
  echo "=== Копирую WorldId.xml ==="
  cp /work/client_data_full_all/World/WorldId.xml /root/.wine/drive_c/tmp/WorldId.bxml
  ls -lh /root/.wine/drive_c/tmp/

  echo ""
  echo "=== Конвертирую ==="
  cd /work/tools/encdec
  wine xml.exe "C:\\tmp\\WorldId.bxml" "C:\\tmp\\WorldId.xml" 2>&1

  echo ""
  echo "=== Результат ==="
  ls -lh /root/.wine/drive_c/tmp/
  echo "--- head 200 строк ---"
  head -200 /root/.wine/drive_c/tmp/WorldId.xml 2>&1 || cat /root/.wine/drive_c/tmp/WorldId.xml 2>&1 | head -200

  echo ""
  echo "=== Теперь конвертирую все 418 файлов World ==="
  cd /root/.wine/drive_c/tmp
  rm -f /root/.wine/drive_c/tmp/*.xml 2>/dev/null
  for f in /work/client_data_full_all/World/*.xml; do
    base=$(basename "$f")
    cp "$f" "/root/.wine/drive_c/tmp/$base.bxml"
    wine /work/tools/encdec/xml.exe "C:\\tmp\\${base}.bxml" "C:\\tmp\\${base}" > /dev/null 2>&1
  done
  ls /root/.wine/drive_c/tmp/ | wc -l
  echo "Скопировано:"
  ls /root/.wine/drive_c/tmp/ | head -20

  # Копируем обратно в /work
  mkdir -p /work/client_data_bxml_converted/World
  cp /root/.wine/drive_c/tmp/*.xml /work/client_data_bxml_converted/World/ 2>/dev/null || true
  ls /work/client_data_bxml_converted/World/ | wc -l
'

echo ""
echo "=== Проверяю на хосте ==="
ls ~/Documents/Aion8.4-Clean/client_data_bxml_converted/World/ | head -20
echo ""
head -100 ~/Documents/Aion8.4-Clean/client_data_bxml_converted/World/WorldId.xml 2>&1 || true

docker rm -f aion_bxml
