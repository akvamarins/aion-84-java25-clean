#!/bin/bash
cd ~/Documents/Aion780-Clean
# fix GS -> LS address for Docker
sed -i '' 's/127.0.0.1:9014/login:9014/g' AL-Game/config/network/network.properties
sed -i '' 's/127.0.0.1:9021/login:9021/g' AL-Game/config/network/network.properties
cat AL-Game/config/network/network.properties | grep login.address
./build_java21_docker.sh
docker compose -f docker-compose.java21.yml down
docker compose -f docker-compose.java21.yml up
