#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instance_exit/instance_exit.xml"
txt = BASE.read_text(errors='ignore')

template = '<instance_exit instance_id="302430000" exit_world="800030000" race="PC_ALL" x="1192.1702" y="1506.3175" z="253.7151" h="58"/>'

for mid in [302550000,302610000,302620000,800090000,800100000,800110000,800120000,800130000,302760000,302761000]:
    if str(mid) not in txt:
        new_entry = template.replace('302430000', str(mid))
        # add comment
        new_entry = f'\t<!-- {mid} - 8.4 NEW -->\n\t{new_entry}\n'
        txt = txt.replace('</instance_exits>', new_entry + '</instance_exits>')
        print(f"Added exit for {mid}")

BASE.write_text(txt, encoding='utf-8')
print("Done exits")
