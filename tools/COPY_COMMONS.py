#!/usr/bin/env python3
import pathlib, shutil
src = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Commons/target/AL-Commons-8.0-SNAPSHOT.jar"
dst = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/libs/al-commons.jar"
shutil.copy(src, dst)
print(f"Copied {src} -> {dst}")

# Also copy to AL-Login libs if exists
login_libs = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Login/libs"
if login_libs.exists():
    for f in login_libs.glob("*commons*"):
        print(f"Found login commons {f}")
    # copy as well
    dst2 = login_libs / "al-commons.jar"
    if dst2.exists():
        shutil.copy(src, dst2)
        print(f"Copied to {dst2}")
