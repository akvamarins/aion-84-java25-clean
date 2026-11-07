#!/bin/bash
cd ~/Documents/Aion780-Clean

# Update gameservers mask to 0.0.0.0 via docker mysql client
docker run --rm --add-host=host.docker.internal:host-gateway mysql:8.0 mysql -h host.docker.internal -P 3306 -u root -p123456 -e "SELECT * FROM al_server_ls.gameservers; UPDATE al_server_ls.gameservers SET mask='0.0.0.0' WHERE id=1; SELECT * FROM al_server_ls.gameservers;"

echo "Mask updated, restarting..."
docker compose -f docker-compose.java21.yml down
docker compose -f docker-compose.java21.yml up
