#!/usr/bin/env python3
import pathlib, re
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/dataholders/StaticData.java"
txt = p.read_text(errors='ignore')
# find itemData field
for m in re.finditer(r'@XmlElement.*\n.*item.*', txt, re.IGNORECASE):
    print(m.group(0))
print("---")
# raw
print(txt[txt.lower().find('itemdata'):txt.lower().find('itemdata')+2000])
