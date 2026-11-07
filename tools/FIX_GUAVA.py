#!/usr/bin/env python3
import pathlib, shutil
src = pathlib.Path.home() / ".m2/repository/com/google/guava/guava/19.0/guava-19.0.jar"
dst1 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/libs/guava-19.0.jar"
dst2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Login/libs/guava-19.0.jar"
shutil.copy(src, dst1)
shutil.copy(src, dst2)
print(f"Copied guava 19.0")

# Also copy commons
src_c = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Commons/target/AL-Commons-8.0-SNAPSHOT.jar"
for dst in [pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/libs/al-commons.jar",
            pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Login/libs/al-commons.jar"]:
    shutil.copy(src_c, dst)
    print(f"Copied commons to {dst}")
