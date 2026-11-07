#!/usr/bin/env python3
import pathlib, re

REAL_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
DROP_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"

drop_ids=set()
for f in DROP_BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_drop npc_id="(\d+)"', txt):
        drop_ids.add(int(m.group(1)))

real_ids={}
for line in REAL_FILE.read_text().splitlines():
    if '|' in line:
        try:
            nid = int(line.split('|')[0])
            name = line.split('|',1)[1]
            real_ids[nid]=name
        except:
            pass

missing = []
for nid,name in real_ids.items():
    if nid not in drop_ids:
        missing.append((nid,name))

print(f"Missing drops: {len(missing)}")
for nid,name in missing[:30]:
    print(f"{nid} {name}")

# generate drops for missing
# Use same template as before: kinah + materials
out_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops/400080000_Aphsaranta_MISSING_903.xml"
lines=['<?xml version="1.0" encoding="UTF-8"?>','<npc_drops>']
for nid,name in missing:
    # determine if boss
    is_boss = 'Boss' in name
    lines.append(f'    <npc_drop npc_id="{nid}">')
    lines.append(f'        <drop_group name="KINAH" race="PC_ALL">')
    lines.append(f'            <drop item_id="182400001" chance="100.0" min_amount="800000" max_amount="1500000" no_reduce="false" eachmember="false" name="Kinah"/>')
    lines.append(f'        </drop_group>')
    if not is_boss:
        lines.append(f'        <drop_group name="MATERIAL" race="PC_ALL">')
        lines.append(f'            <drop item_id="152003070" chance="15.0" min_amount="1" max_amount="2" no_reduce="false" eachmember="false"/>')
        lines.append(f'            <drop item_id="152003071" chance="15.0" min_amount="1" max_amount="2" no_reduce="false" eachmember="false"/>')
        lines.append(f'            <drop item_id="152003072" chance="10.0" min_amount="1" max_amount="1" no_reduce="false" eachmember="false"/>')
        lines.append(f'            <drop item_id="166020045" chance="5.0" min_amount="1" max_amount="1" no_reduce="false" eachmember="false"/>')
        lines.append(f'        </drop_group>')
    else:
        lines.append(f'        <drop_group name="ULTIMATE" race="PC_ALL">')
        lines.append(f'            <drop item_id="188057266" chance="10.0" min_amount="1" max_amount="1" no_reduce="false" eachmember="false"/>')
        lines.append(f'            <drop item_id="166020044" chance="15.0" min_amount="1" max_amount="1" no_reduce="false" eachmember="false"/>')
        lines.append(f'        </drop_group>')
    lines.append(f'    </npc_drop>')
lines.append('</npc_drops>')
out_path.write_text("\n".join(lines), encoding='utf-8')
print(f"Wrote {len(missing)} missing drops to {out_path}")
