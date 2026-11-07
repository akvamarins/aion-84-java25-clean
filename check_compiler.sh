#!/bin/bash
cd ~/Documents/Aion780-Clean
chmod +x fix_java21_pom.sh
./fix_java21_pom.sh

# Now find and patch the in-game Java compiler that warns "source value 8 is obsolete"
echo "=== Searching for JavaCompiler source=8 ==="
grep -rn "setSource\|source.*8\|Source.*8" AL-Commons/src/com/aionemu/commons/scripting/ --include="*.java" | head -30
grep -rn "getCompiler\|JavaCompiler\|-source" AL-Game/src/ --include="*.java" | grep -i "8" | head -30
