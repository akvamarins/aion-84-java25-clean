#!/bin/bash
# Полный переход 7.9 -> 8.4 Retail Clean - для Мака
# Запускать из ~/Documents/Aion8.4-Clean/

set -e
BASE=~/Documents/Aion8.4-Clean
CLIENT=~/Downloads/aion
EXTRACTED=~/Downloads/aion_extracted
GEO_TMP=$BASE/geodata_tmp

echo "=== 1. Проверка клиента ==="
if [ ! -d "$CLIENT/Data" ]; then
  echo "Клиент не найден в $CLIENT"
  echo "Распай aion.rar: cd ~/Downloads && ./rar/unrar x aion.rar"
  exit 1
fi
echo "Клиент найден: $(du -sh $CLIENT | cut -f1)"

echo ""
echo "=== 2. Распаковка PAKов 8.4 (с дешифровкой) ==="
# Используем PakExtract.java который уже под 8.4
cd $BASE/tools
javac PakExtract.java
mkdir -p $GEO_TMP
echo "Распаковка World.pak..."
java PakExtract "$CLIENT/Data" "$GEO_TMP" 2>&1 | tail -20

echo ""
echo "=== 3. Проверка что вытащилось ==="
ls -lh $GEO_TMP/*.mesh 2>/dev/null || echo "models.mesh еще нет"
ls -lh $GEO_TMP/*.geo 2>/dev/null || echo "geo еще нет"
ls $BASE/AL-Game/data/static_data/skills/ | wc -l

echo ""
echo "=== 4. Генерация геодаты 8.4 ==="
# GeoConvert из tools
if [ -f "$BASE/tools/GeoConvert.java" ]; then
  echo "Компилируем GeoConvert..."
  cd $BASE/tools
  javac -cp ".:$BASE/AL-Game/libs/*" GeoConvert.java -d .
  echo "Запуск конвертации..."
  # Ожидает models.mesh в geodata_tmp
  # Если есть models.mesh от 7.9 - копируем
  if [ -f ~/Downloads/aion_extracted/models.mesh ]; then
    cp ~/Downloads/aion_extracted/models.mesh $GEO_TMP/
  fi
  # java GeoConvert $GEO_TMP $BASE/AL-Game/data/geo
fi

echo ""
echo "=== 5. Фикс базы - импорт оригинала из Downloads ==="
echo "В Navicat / mysql выполни:"
echo "  mysql -u root -p al_server_ls < ~/Downloads/al_server_ls.sql"
echo "  mysql -u root -p al_server_gs < ~/Downloads/al_server_gs.sql"
echo "Затем добавь GM акк:"
echo "  INSERT INTO account_data (name,password,access_level) VALUES ('admin', SHA1('admin'), 3);"

echo ""
echo "=== 6. Фикс ретейл TODO из RETAIL_TODO.md ==="
echo " - Item 190080010 Lesser Minion Contract"
echo "   Проверить в AL-Game/data/static_data/items/item_etc_templates.xml"
echo " - Quest 15545, 19900 - заглушки"
echo " - NPC Haml"
echo " - models.mesh 1.2GB и meshs_full.geo 1.6GB"
echo "   После генерации включи в config/main/geodata.properties:"
echo "   gameserver.geodata.enable = true"

echo ""
echo "=== 7. ipconfig.xml для твоего сетапа ==="
cat $BASE/AL-Game/config/network/ipconfig.xml
echo ""
echo "Для игры с Windows PC на Маке 192.168.31.78 - текущий конфиг правильный:"
echo '  <ipconfig default="192.168.31.78">'
echo '    <iprange min="192.168.0.0" max="192.168.255.255" address="192.168.31.78"/>'
echo '    <iprange min="127.0.0.1" max="127.0.255.255" address="127.0.0.1"/>'
echo '  </ipconfig>'

echo ""
echo "=== Готово ==="
echo "Запуск:"
echo "  ./start_ls_mac.sh"
echo "  ./start_gs_mac_intel.sh"
echo "Логи: tail -f AL-Game/log/console.log"
