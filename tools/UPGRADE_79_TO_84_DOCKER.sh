#!/bin/bash
# UPGRADE_79_TO_84_DOCKER.sh - фикс парсинга database.properties

BASE=$HOME/Documents/Aion8.4-Clean
SQL_DIR=$BASE/AL-Game/sql/update
GS_SQL_DIR=$BASE/AL-Game/sql

# Правильный парсинг с экранированием точки и началом строки
DB_USER=$(grep -E "^database\.user" $BASE/AL-Game/config/network/database.properties | cut -d'=' -f2 | xargs)
DB_PASS=$(grep -E "^database\.password" $BASE/AL-Game/config/network/database.properties | cut -d'=' -f2 | xargs)
DB_URL=$(grep -E "^database\.url" $BASE/AL-Game/config/network/database.properties | cut -d'=' -f2 | xargs)
DB_NAME=$(echo "$DB_URL" | sed -E 's|.*/([^?]+).*|\1|')

DB_USER=${DB_USER:-root}
DB_PASS=${DB_PASS:-123456}
DB_NAME=${DB_NAME:-al_server_gs}

echo "=== Ищу MySQL контейнер ==="
MYSQL_CONTAINER=$(docker ps --format "{{.Names}}" | grep -i -E "mysql|mariadb|aion.*db|db.*aion" | head -1)
if [ -z "$MYSQL_CONTAINER" ]; then
  MYSQL_CONTAINER=$(docker ps --format "{{.ID}} {{.Image}} {{.Names}}" | grep -i -E "mysql|mariadb" | awk '{print $3}' | head -1)
fi

if [ -z "$MYSQL_CONTAINER" ]; then
  echo "Не нашел MySQL контейнер. Запущено:"
  docker ps --format " - {{.Names}} ({{.Image}})"
  exit 1
fi

echo "Нашел контейнер: $MYSQL_CONTAINER"
echo "DB: $DB_USER / $DB_NAME / pass: $DB_PASS"
echo "SQL dir: $SQL_DIR"
echo ""

FILES=(
  "0-player_cubic-25-9-2018.sql"
  "1-player_ranking-02-10-2018.sql"
  "3-new_class-27.07.2019.sql"
  "4-silver_star-11.02.2020.sql"
  "5-Seal-06.04.2020.sql"
  "6-atreian_passport.sql"
  "7-skill_motions.sql"
  "8-SkinSkill-01.05.2020.sql"
  "9-Field Fame System-10.07.2020.sql"
  "10-RealItemRndBonus.sql"
  "11-Grind-27.10.2020.sql"
  "12-Achievements-01.11.2020.sql"
  "13-Lumiel-01.11.2020.sql"
  "14-PlayerCollection-1.11.2020.sql"
  "15-WorldPlayTime-11.11.2020.sql"
  "16-transformation-12-12-2020.sql"
  "Hotfix for Houses.sql"
)

for f in "${FILES[@]}"; do
  full="$SQL_DIR/$f"
  if [ -f "$full" ]; then
    echo -n " -> $f ... "
    LOG=$(docker exec -i "$MYSQL_CONTAINER" mysql -u"$DB_USER" -p"$DB_PASS" "$DB_NAME" < "$full" 2>&1)
    if echo "$LOG" | grep -qi "ERROR"; then
      echo "ОШИБКА / уже применен:"
      echo "$LOG" | head -5
    else
      echo "OK"
    fi
  else
    echo "SKIP $f не найден"
  fi
done

echo ""
echo "=== Готово ==="
echo "Таблиц в $DB_NAME:"
docker exec -i "$MYSQL_CONTAINER" mysql -u"$DB_USER" -p"$DB_PASS" "$DB_NAME" -e "SHOW TABLES;" 2>&1 | tail -20
echo "Всего таблиц: $(docker exec -i "$MYSQL_CONTAINER" mysql -u"$DB_USER" -p"$DB_PASS" "$DB_NAME" -e "SHOW TABLES;" 2>&1 | wc -l)"
