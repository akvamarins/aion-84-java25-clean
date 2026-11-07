#!/bin/bash
cd ~/Documents/Aion780-Clean
grep -R "source.*8\|-source\|--release" --include="*.java" AL-Game/src AL-Commons/src AL-Login/src | grep -i "compiler\|javac\|source" | head -30
echo "---"
grep -R "1.8\|8.*obsolete" --include="*.java" AL-Commons/src/com/aionemu/commons/scripting | head -20
