#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/config/main/drop.properties"
txt = BASE.read_text(errors='ignore')
print(txt)
