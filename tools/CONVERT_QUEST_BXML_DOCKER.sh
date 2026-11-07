#!/bin/bash
# CONVERT_QUEST_BXML_DOCKER.sh - конвертит Quest/*.xml bxml -> utf8
set -e
BASE="$HOME/Documents/Aion8.4-Clean"
CLIENT="$BASE/client_data_full_all/Quest"
OUT="$BASE/client_data_bxml_converted/Quest"
mkdir -p "$OUT"

# берем xml.exe из AL-Tools или из aion tools
# используем тот же что для World
XML_EXE="$BASE/tools/xml.exe"
if [ ! -f "$XML_EXE" ]; then
  echo "xml.exe не найден в $BASE/tools, ищу в AL-Game/tools"
  XML_EXE="$BASE/AL-Game/tools/xml.exe"
fi
if [ ! -f "$XML_EXE" ]; then
  echo "Не найден xml.exe, скачиваю из Beyond-Aion?"
  # попробуем найти в Downloads
  find "$HOME" -name "xml.exe" -type f 2>/dev/null | head
  exit 1
fi

echo "Использую $XML_EXE"

docker run --rm \
  -v "$CLIENT:/client:ro" \
  -v "$OUT:/out" \
  -v "$(dirname "$XML_EXE"):/tools:ro" \
  -w /tools \
  --entrypoint wine \
  ghcr.io/beyond-aion/wine:latest \
  xml.exe /client/quest.xml /out/quest.xml

echo "Конвертация завершена, проверяю:"
ls -lh "$OUT"/
head -c 1000 "$OUT/quest.xml"
