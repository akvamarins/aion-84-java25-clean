#!/bin/bash
cd ~/Documents/Aion8.4-Clean/AL-Login
export JAVA_HOME=$(/usr/libexec/java_home -v 21)
export PATH=$JAVA_HOME/bin:$PATH
echo "JAVA_HOME=$JAVA_HOME"
java -version
java -Xms512m -Xmx1024m \
  --add-opens=java.base/java.lang=ALL-UNNAMED \
  --add-opens=java.base/java.util=ALL-UNNAMED \
  --add-opens=java.base/java.io=ALL-UNNAMED \
  --add-opens=java.base/java.net=ALL-UNNAMED \
  --add-opens=java.base/java.sql=ALL-UNNAMED \
  -Dfile.encoding=UTF-8 \
  -cp "target/AL-Login-8.0-SNAPSHOT.jar:libs/*" com.aionemu.loginserver.LoginServer
