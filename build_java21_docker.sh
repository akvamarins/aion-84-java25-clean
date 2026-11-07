#!/bin/bash
cd ~/Documents/Aion780-Clean

# Build all with shared m2 repo - from root pom to install parent
docker run --rm \
  -v $(pwd):/build \
  -v /Users/viktorszvirblis/.m2:/root/.m2 \
  -w /build \
  maven:3.9-eclipse-temurin-21 \
  mvn clean install -DskipTests -q

echo "Build done, jars:"
ls -lh AL-Game/target/*.jar AL-Commons/target/*.jar AL-Login/target/*.jar 2>&1 | tail -10
