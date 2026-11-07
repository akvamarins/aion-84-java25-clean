#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/model/templates/spawns/Spawn.java"
txt = p.read_text(encoding='utf-8', errors='ignore')
txt = txt.replace(
    'int heading = h != null ? h : 0;\n\t\t\tspawnTemplates.add(new SpawnSpotTemplate(x, y, z, heading, 0, null, 0));',
    'int heading = h != null ? h : 0;\n\t\t\tspawnTemplates.add(new SpawnSpotTemplate(x, y, z, (byte) heading, 0, null, 0));'
)
p.write_text(txt, encoding='utf-8')
print("Fixed Spawn.java byte cast")
