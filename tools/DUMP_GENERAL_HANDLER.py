#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/instance/handlers/GeneralInstanceHandler.java"
txt = BASE.read_text(errors='ignore')
print(txt[:8000])
