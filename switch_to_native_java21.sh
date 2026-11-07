#!/bin/bash
cd ~/Documents/Aion780-Clean

echo "=== Switching to NATIVE Java 21 (no Docker) ==="

# 1. Stop docker
docker compose -f docker-compose.java21.yml down 2>/dev/null
docker rm -f aion780-clean-mysql-1 2>/dev/null

# 2. Revert configs to localhost
sed -i '' 's/host.docker.internal:3306/localhost:3306/g' AL-Game/config/network/database.properties
sed -i '' 's/mysql:3306/localhost:3306/g' AL-Game/config/network/database.properties
sed -i '' 's/host.docker.internal:3306/localhost:3306/g' AL-Login/config/network/database.properties
sed -i '' 's/mysql:3306/localhost:3306/g' AL-Login/config/network/database.properties
sed -i '' 's/login:9014/127.0.0.1:9014/g' AL-Game/config/network/network.properties
sed -i '' 's/login:9021/127.0.0.1:9021/g' AL-Game/config/network/network.properties

echo "DB URL GS:"
grep jdbc AL-Game/config/network/database.properties
echo "DB URL LS:"
grep jdbc AL-Login/config/network/database.properties
echo "Login address:"
grep login.address AL-Game/config/network/network.properties

# 3. Fix gameservers mask to 0.0.0.0 via docker mysql client (to your local MySQL)
echo "Fixing gameservers mask to 0.0.0.0..."
docker run --rm --add-host=host.docker.internal:host-gateway mysql:8.0 mysql -h host.docker.internal -P 3306 -u root -p123456 -e "UPDATE al_server_ls.gameservers SET mask='0.0.0.0' WHERE id=1; SELECT * FROM al_server_ls.gameservers;"

# 4. Build with native Java 21 (no docker maven, use your new JDK)
export JAVA_HOME=$(/usr/libexec/java_home -v 21)
export PATH=$JAVA_HOME/bin:$PATH
echo "JAVA_HOME=$JAVA_HOME"
java -version
mvn clean install -DskipTests -q
echo "Build done:"
ls -lh AL-Game/target/*.jar AL-Login/target/*.jar | tail -5

# 5. Create native start scripts with Java 21 ZGC
cat > start_gs_native_java21.sh <<'EOS'
#!/bin/bash
cd "$(dirname "$0")/AL-Game"
export JAVA_HOME=$(/usr/libexec/java_home -v 21)
export PATH=$JAVA_HOME/bin:$PATH
java -Xms2G -Xmx4G -XX:+UseZGC -XX:+ZGenerational -XX:+UseStringDeduplication \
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
EOS

cat > start_ls_native_java21.sh <<'EOS'
#!/bin/bash
cd "$(dirname "$0")/AL-Login"
export JAVA_HOME=$(/usr/libexec/java_home -v 21)
export PATH=$JAVA_HOME/bin:$PATH
java -Xms512m -Xmx1G -XX:+UseG1GC \
  --add-opens=java.base/java.lang=ALL-UNNAMED \
  --add-opens=java.base/java.util=ALL-UNNAMED \
  -Dfile.encoding=UTF-8 \
  -cp "target/AL-Login-8.0-SNAPSHOT.jar:libs/*:../AL-Commons/target/AL-Commons-8.0-SNAPSHOT.jar" com.aionemu.loginserver.LoginServer
EOS

chmod +x start_gs_native_java21.sh start_ls_native_java21.sh

echo "=== Ready ==="
echo "Run in 2 terminals:"
echo "  ./start_ls_native_java21.sh"
echo "  ./start_gs_native_java21.sh"
