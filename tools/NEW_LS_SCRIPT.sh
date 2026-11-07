#!/bin/bash
cd "$(dirname "$0")/AL-Login"
export JAVA_HOME=$(/usr/libexec/java_home -v 17)
export PATH=$JAVA_HOME/bin:$PATH
echo "JAVA_HOME=$JAVA_HOME"
java -version
java -Xms512m -Xmx1G -XX:+UseG1GC \
  --add-opens=java.base/java.lang=ALL-UNNAMED \
  --add-opens=java.base/java.util=ALL-UNNAMED \
  -Dfile.encoding=UTF-8 \
  -cp "target/AL-Login-8.0-SNAPSHOT.jar:libs/*:../AL-Commons/target/AL-Commons-8.0-SNAPSHOT.jar" com.aionemu.loginserver.LoginServer
