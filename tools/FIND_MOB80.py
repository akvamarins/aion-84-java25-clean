#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates.xml"
txt = BASE.read_text(errors='ignore')
# find all lvl 80 with rank NOVICE or SEASONED
for m in re.finditer(r'<npc_template npc_id="(\d+)" level="80" name="([^"]+)" name_id="\d+" name_desc="([^"]+)" height="[^"]+" rank="([^"]+)" rating="([^"]+)" race="([^"]+)" tribe="([^"]+)"', txt):
    nid, name, desc, rank, rating, race, tribe = m.groups()
    if rank in ("NOVICE","SEASONED") and rating=="NORMAL" and int(nid)>200000 and int(nid)<300000:
        print(f"{nid} {name} {desc} {rank} {rating} {race} {tribe}")
        if int(nid)>250000:
            break
