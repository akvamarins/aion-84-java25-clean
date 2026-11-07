#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/instance/InstanceEngine.java"
txt = BASE.read_text(errors='ignore')
print(txt[:10000])
