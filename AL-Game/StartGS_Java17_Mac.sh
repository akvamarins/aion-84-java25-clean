#!/bin/sh
# Game Server - Java 17 STABLE for Mac Intel
cd "$(dirname "$0")"

JAVA_HOME=$(/usr/libexec/java_home -v 17 2>/dev/null)
if [ -z "$JAVA_HOME" ]; then
  JAVA_HOME=/Library/Java/JavaVirtualMachines/temurin-17.jdk/Contents/Home
fi

JAVA="$JAVA_HOME/bin/java"

echo "Starting AL-Game 7.9 with Java 17..."
echo "JAVA: $JAVA"
$JAVA -version

$JAVA -Xms2048m -Xmx4096m \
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
  -Dfile.encoding=UTF-8 \
  -cp "target/AL-Game-8.0-SNAPSHOT.jar:libs/*:../AL-Commons/target/AL-Commons-8.0-SNAPSHOT.jar" com.aionemu.gameserver.GameServer
