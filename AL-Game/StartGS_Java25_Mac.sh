#!/bin/bash
cd "$(dirname "$0")"
JAVA_HOME=/Library/Java/JavaVirtualMachines/temurin-25.jdk/Contents/Home
if [ ! -d "$JAVA_HOME" ]; then
  JAVA_HOME=$(/usr/libexec/java_home -v 25 2>/dev/null)
fi
JAVA="$JAVA_HOME/bin/java"
echo "Starting AL-Game 8.4 with Java 25..."
echo "JAVA: $JAVA"
$JAVA -version

$JAVA -Xms2048m -Xmx6144m \
  -XX:+UseG1GC -XX:+UseStringDeduplication \
  --add-opens=java.base/java.lang=ALL-UNNAMED \
  --add-opens=java.base/java.util=ALL-UNNAMED \
  --add-opens=java.base/java.lang.reflect=ALL-UNNAMED \
  --add-opens=java.base/java.io=ALL-UNNAMED \
  --add-opens=java.base/java.math=ALL-UNNAMED \
  --add-opens=java.base/java.text=ALL-UNNAMED \
  --add-opens=java.base/java.net=ALL-UNNAMED \
  --add-opens=java.base/java.nio=ALL-UNNAMED \
  --add-opens=java.base/sun.nio.ch=ALL-UNNAMED \
  --add-opens=java.base/jdk.internal.misc=ALL-UNNAMED \
  --add-opens=java.base/java.security=ALL-UNNAMED \
  --add-opens=java.base/jdk.internal.reflect=ALL-UNNAMED \
  --add-opens=java.base/java.util.concurrent=ALL-UNNAMED \
  --add-opens=java.base/java.util.concurrent.locks=ALL-UNNAMED \
  --add-opens=java.base/java.sql=ALL-UNNAMED \
  -Djdk.xml.maxElementDepth=1000 \
  -Djdk.xml.totalEntitySizeLimit=0 \
  -Djdk.xml.maxGeneralEntitySizeLimit=0 \
  -Dfile.encoding=UTF-8 \
  -cp "target/AL-Game-8.0-SNAPSHOT.jar:libs/*:../AL-Commons/target/AL-Commons-8.0-SNAPSHOT.jar" com.aionemu.gameserver.GameServer
