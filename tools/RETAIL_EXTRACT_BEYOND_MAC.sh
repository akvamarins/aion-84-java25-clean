#!/bin/bash
# Beyond extractor для Мака - использует pak2zip через Wine + xml.exe
# Для 8.4 ретейла - вытаскивает серверные файлы

CLIENT=~/Downloads/aion
TOOLS=~/Documents/Aion8.4-Clean/tools/encdec
OUT=~/Downloads/aion_extracted_server

mkdir -p "$OUT"

echo "=== Проверка Wine ==="
if ! which wine >/dev/null; then
  echo "Установи Wine: brew install --cask wine-stable"
  exit 1
fi

echo "=== Распаковка PAKов через pak2zip.exe (Beyond) ==="
find "$CLIENT/Data" -name "*.pak" | while read pak; do
  echo "-> $pak"
  wine "$TOOLS/pak2zip.exe" "$pak" "$OUT/$(basename $pak).zip" 2>/dev/null
done

echo "=== Распаковка ZIPов ==="
cd "$OUT"
for z in *.zip; do
  [ -e "$z" ] || continue
  unzip -o "$z" >/dev/null 2>&1
done

echo "=== Конверт BXML -> XML ==="
find "$OUT" -name "*.bxml" | while read bxml; do
  wine "$TOOLS/xml.exe" "$bxml" 2>/dev/null
done

echo "=== Серверные файлы ==="
find "$OUT" -iname "*skill*.xml" | head -20
find "$OUT" -iname "*item*.xml" | head -20
find "$OUT" -iname "*npc*.xml" | head -20
find "$OUT" -iname "*quest*.xml" | head -20
find "$OUT" -name "models.mesh" -exec ls -lh {} \;

echo "Готово в $OUT"
echo "Копируй в AL-Game/data/static_data/"
