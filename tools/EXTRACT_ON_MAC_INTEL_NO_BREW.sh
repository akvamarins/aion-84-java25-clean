#!/bin/bash
# Чистый Mac Intel экстрактор 8.4 без brew/wine - через beyond-aion Java geobuilder
# Фикс для Intel Mac

BASE=~/Documents/Aion8.4-Clean
CLIENT=~/Downloads/aion
OUT=$BASE/geodata_tmp
GEOBUILDER_DIR=/tmp/aion-geobuilder

echo "=== 1. Проверка Java 21 ==="
java -version

echo ""
echo "=== 2. beyond-aion geobuilder ==="
if [ ! -d "$GEOBUILDER_DIR" ]; then
  git clone https://github.com/beyond-aion/aion-geobuilder.git $GEOBUILDER_DIR
fi
cd $GEOBUILDER_DIR

echo ""
echo "=== 3. Сборка (если нужно) ==="
if ! which mvn >/dev/null; then
  echo "Maven не найден, пробую ./mvnw"
  if [ -f "./mvnw" ]; then
    ./mvnw package -DskipTests
  else
    echo "Скачай Maven с https://maven.apache.org/download.cgi"
    exit 1
  fi
else
  # если уже собран - пропускаем, иначе собираем
  if [ ! -f "target/aion-geobuilder-"*.jar ] && [ ! -f "target/geobuilder-"*.jar ]; then
    mvn package -DskipTests
  fi
fi

echo ""
echo "=== 4. Ищу jar ==="
ls -lh target/*.jar
# Ищем правильный jar - не lib, а с main
JAR=$(find target -maxdepth 1 -name "*.jar" ! -name "*lib*" -type f | grep -E "geobuilder|aion" | head -1)
if [ -z "$JAR" ]; then
  JAR=$(find target -maxdepth 1 -name "*.jar" -type f | head -1)
fi
echo "Jar: $JAR"
if [ -z "$JAR" ]; then
  echo "Jar не найден! Смотри target/"
  exit 1
fi

echo ""
echo "=== 5. Распаковка клиента 8.4 на Маке (без Wine) ==="
echo "Клиент: $CLIENT"
echo "Выход: $OUT"
mkdir -p $OUT

# Правильный вызов: java -jar jar client -o out
java -jar "$JAR" "$CLIENT" -o "$OUT" -v

echo ""
echo "=== 6. Результат ==="
ls -lh $OUT/models.mesh 2>/dev/null || echo "models.mesh не создался, ищу..."
find $OUT -name "models.mesh" -exec ls -lh {} \;
ls -lh $OUT/*.geo 2>/dev/null | head -20
echo "Всего файлов в OUT: $(ls $OUT/ | wc -l)"

echo ""
echo "Если все ок - копируй в сервер:"
echo "cp $OUT/models.mesh $BASE/AL-Game/data/geo/ 2>/dev/null || cp \$(find $OUT -name models.mesh) $BASE/AL-Game/data/geo/"
echo "cp $OUT/*.geo $BASE/AL-Game/data/geo/ 2>/dev/null || cp \$(find $OUT -name *.geo) $BASE/AL-Game/data/geo/"
