#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/bind_points/bind_points.xml"
txt = BASE.read_text(errors='ignore')
print(txt[:4000])
