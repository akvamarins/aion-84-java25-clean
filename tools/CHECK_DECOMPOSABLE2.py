#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.[STRIPPED 76 bytes].xml"
with open(BASE, 'rb') as f:
    data = f.read()
# find around 140001580
idx = data.find(b'140001580')
print(data[idx-50:idx+100])
# check for invalid char 0x...
# line 59537 invalid token at col 49 - maybe contains control char
txt = BASE.read_text(errors='ignore')
lines = txt.splitlines()
line = lines[59536]
print(repr(line))
# check ord of each char
for i,c in enumerate(line):
    if ord(c)>127 or ord(c)<32:
        print(i, ord(c), c)
