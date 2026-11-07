#!/bin/bash
# Проверка базы aion-mysql в Docker
docker ps | grep aion-mysql || echo "Docker контейнер не запущен, запускаю..."
docker start aion-mysql 2>/dev/null || docker run --name aion-mysql -e MARIADB_ROOT_PASSWORD=123456 -e MYSQL_ROOT_PASSWORD=123456 -p 3306:3306 -d mariadb:10.6 --character-set-server=utf8 --collation-server=utf8_general_ci
sleep 5
docker exec -i aion-mysql mysql -u root -p123456 -e "SHOW DATABASES; USE al_server_ls; SHOW TABLES; SELECT * FROM gameservers; USE al_server_gs; SHOW TABLES;" 2>&1 | head -30
