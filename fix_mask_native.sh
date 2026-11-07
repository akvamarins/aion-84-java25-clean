#!/bin/bash
cd ~/Documents/Aion780-Clean

# найти mysql клиент
echo "=== Searching mysql binary ==="
find /usr/local -name mysql -type f 2>/dev/null | head -5
find /opt -name mysql -type f 2>/dev/null | head -5
ls -lh /usr/local/mysql/bin/mysql 2>&1
ls -lh /Applications/MySQLWorkbench.app 2>&1 | head -5

# попробовать через docker еще раз с verbose
echo "=== Trying to update gameservers via docker mysql ==="
docker run --rm --add-host=host.docker.internal:host-gateway mysql:8.0 mysql -h host.docker.internal -P 3306 -u root -p123456 -e "SHOW DATABASES; SELECT * FROM al_server_ls.gameservers;"

# fallback: via local java updater (uses same driver as GS)
echo "=== Fallback: java updater ==="
export JAVA_HOME=$(/usr/libexec/java_home -v 21)
cat > /tmp/FixMask.java <<'JAVA'
import java.sql.*;
public class FixMask {
 public static void main(String[] args) throws Exception {
  String url = "jdbc:mysql://localhost:3306/al_server_ls?useUnicode=true&characterEncoding=UTF-8";
  Connection con = DriverManager.getConnection(url, "root", "123456");
  Statement st = con.createStatement();
  ResultSet rs = st.executeQuery("SELECT * FROM gameservers");
  while(rs.next()){ System.out.println(rs.getInt("id")+" "+rs.getString("mask")+" "+rs.getString("password")); }
  int u = st.executeUpdate("UPDATE gameservers SET mask='0.0.0.0' WHERE id=1");
  System.out.println("Updated rows: "+u);
  rs = st.executeQuery("SELECT * FROM gameservers");
  while(rs.next()){ System.out.println("AFTER: "+rs.getInt("id")+" "+rs.getString("mask")+" "+rs.getString("password")); }
  con.close();
 }
}
JAVA
javac -cp "AL-Game/libs/mysql-connector-java-*.jar:AL-Game/libs/*" /tmp/FixMask.java -d /tmp
java -cp "/tmp:AL-Game/libs/mysql-connector-java-*.jar:AL-Game/libs/*" FixMask
