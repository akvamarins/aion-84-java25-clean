#!/usr/bin/env python3
import pathlib, subprocess, os, shutil
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
os.chdir(base)
print("Building AL-Commons...")
subprocess.run(["mvn","-pl","AL-Commons","-am","clean","package","-DskipTests"], check=False)
print("Building AL-Game...")
subprocess.run(["mvn","-pl","AL-Game","-am","package","-DskipTests"], check=False)

# Copy commons jar
src = base / "AL-Commons/target/AL-Commons-8.0-SNAPSHOT.jar"
for dest in [base / "AL-Game/libs/al-commons.jar", base / "AL-Login/libs/al-commons.jar"]:
    if src.exists():
        shutil.copy(str(src), str(dest))
        print(f"Copied to {dest}")
