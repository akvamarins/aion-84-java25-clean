#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.[STRIPPED 72 bytes].xml"
print(p.stat().st_size)
print(p.read_text(errors='ignore')[:500])
