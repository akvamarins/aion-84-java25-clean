import pathlib
src = pathlib.Path("/mnt/data/Aventora_Launcher_EN.bat")
if src.exists():
    print(src.read_text(errors='ignore')[:2000])
else:
    print("not found")
    # list /mnt/data
    import os
    print(os.listdir("/mnt/data"))
