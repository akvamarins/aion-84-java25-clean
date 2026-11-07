#!/usr/bin/env python3
import pathlib
for p in [
    pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/instance/PrometunsWorkshopInstance.java",
    pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/instance/stella/StellaPrivateStadiumInstance.java",
    pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/instance/prometun_difficult/PrometunWorkshopDifficultInstance.java"
]:
    txt = p.read_text(errors='ignore')
    print(f"=== {p.name} ===")
    print(txt[:5000])
    print("\n---\n")
