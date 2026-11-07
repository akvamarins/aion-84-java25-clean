#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools"
for f in BASE.glob("*.py"):
    txt = f.read_text(errors='ignore')
    if '400080000' in txt or 'Aphsaranta' in txt:
        print(f.name)
