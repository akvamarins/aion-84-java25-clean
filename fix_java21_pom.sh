#!/bin/bash
cd ~/Documents/Aion780-Clean

echo "=== Updating all pom.xml to Java 21 ==="
sed -i '' 's/<source>17<\/source>/<source>21<\/source>/g' AL-Commons/pom.xml
sed -i '' 's/<target>17<\/target>/<target>21<\/target>/g' AL-Commons/pom.xml
sed -i '' 's/<source>17<\/source>/<source>21<\/source>/g' AL-Game/pom.xml
sed -i '' 's/<target>17<\/target>/<target>21<\/target>/g' AL-Game/pom.xml
sed -i '' 's/<source>17<\/source>/<source>21<\/source>/g' AL-Login/pom.xml
sed -i '' 's/<target>17<\/target>/<target>21<\/target>/g' AL-Login/pom.xml
sed -i '' 's/<source>8<\/source>/<source>21<\/source>/g' AL-Commons/pom.xml
sed -i '' 's/<target>8<\/target>/<target>21<\/target>/g' AL-Commons/pom.xml
sed -i '' 's/<source>8<\/source>/<source>21<\/source>/g' AL-Game/pom.xml
sed -i '' 's/<target>8<\/target>/<target>21<\/target>/g' AL-Game/pom.xml
sed -i '' 's/<source>8<\/source>/<source>21<\/source>/g' AL-Login/pom.xml
sed -i '' 's/<target>8<\/target>/<target>21<\/target>/g' AL-Login/pom.xml

grep -n "source" AL-Commons/pom.xml AL-Game/pom.xml AL-Login/pom.xml pom.xml

echo "=== Finding Java 8 compiler in code (script engine) ==="
grep -R "source.*8" AL-Commons/src/com/aionemu/commons/scripting/ 2>/dev/null | head -20
grep -R "SOURCE.*8\|source.*8" AL-Game/src/com/aionemu/gameserver/ 2>/dev/null | head -20

echo "=== Patching Script compiler ==="
# Usually in ScriptManager or JavaCompiler
find AL-Commons/src AL-Game/src -type f -name "*.java" | xargs grep -l "source.*8" | head -5
