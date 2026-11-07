#!/bin/sh
# Login Server - Java 17 STABLE for Mac Intel
cd "$(dirname "$0")"

JAVA_HOME=$(/usr/libexec/java_home -v 17 2>/dev/null)
if [ -z "$JAVA_HOME" ]; then
  JAVA_HOME=/Library/Java/JavaVirtualMachines/temurin-17.jdk/Contents/Home
fi

JAVA="$JAVA_HOME/bin/java"

echo "Starting AL-Login with Java 17..."
echo "JAVA: $JAVA"
$JAVA -version

$JAVA -Xms64m -Xmx256m \
  --add-opens=java.base/java.lang=ALL-UNNAMED \
  --add-opens=java.base/java.util=ALL-UNNAMED \
  --add-opens=java.base/java.io=ALL-UNNAMED \
  --add-opens=java.base/java.net=ALL-UNNAMED \
  --add-opens=java.base/java.sql=ALL-UNNAMED \
  -Dfile.encoding=UTF-8 \
  -cp "target/AL-Login-8.0-SNAPSHOT.jar:libs/*" com.aionemu.loginserver.LoginServer
