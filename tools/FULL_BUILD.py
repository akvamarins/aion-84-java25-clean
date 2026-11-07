#!/usr/bin/env python3
import pathlib, subprocess, os, sys, shutil
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
os.chdir(base)
print("=== MAVEN BUILD START ===")
result = subprocess.run(["mvn","-pl","AL-Commons,AL-Game","-am","clean","package","-DskipTests"], capture_output=False)
print(f"Build exit code {result.returncode}")
src = base / "AL-Commons/target/AL-Commons-8.0-SNAPSHOT.jar"
for dest in [base / "AL-Game/libs/al-commons.jar", base / "AL-Login/libs/al-commons.jar"]:
    if src.exists():
        shutil.copy(str(src), str(dest))
        print(f"Copied {src} -> {dest}")
