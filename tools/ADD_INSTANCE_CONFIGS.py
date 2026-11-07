#!/usr/bin/env python3
import pathlib, re

# cooltimes
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instance_cooltimes/instance_cooltimes.xml"
txt = BASE.read_text(errors='ignore')

# add missing maps
missing_cooltimes = {
    302620000: (60, 1),  # 60 min, 1 entry
    800090000: (30, 1),
    800100000: (30, 1),
    800110000: (30, 1),
    800120000: (30, 1),
    800130000: (30, 1),
    400080000: (0, 0),  # open world, no cooltime
}

# find pattern
for mid, (cool, entries) in missing_cooltimes.items():
    if str(mid) not in txt:
        # add before </instance_cooltimes>
        new_entry = f'    <instance_cooltime world_id="{mid}" ent_cool_time="0" max_enter_count="{entries}" can_enter_mentee="false" can_enter_mentor="false" ent_dp="0" type="NONE"/>\n'
        # Actually need proper format - look at existing
        # Let's copy from 302610000
        m = re.search(r'<instance_cooltime world_id="302610000".*?/>', txt)
        if m:
            template = m.group(0)
            new_entry = template.replace('302610000', str(mid))
            txt = txt.replace('</instance_cooltimes>', new_entry + '\n</instance_cooltimes>')
            print(f"Added cooltime for {mid}")
        else:
            # fallback generic
            txt = txt.replace('</instance_cooltimes>', new_entry + '\n</instance_cooltimes>')
            print(f"Added generic cooltime for {mid}")

BASE.write_text(txt, encoding='utf-8')

# exits
BASE2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instance_exit/instance_exit.xml"
txt2 = BASE2.read_text(errors='ignore')

missing_exits = [302550000,302610000,302620000,800090000,800100000,800110000,800120000,800130000]
# find template for 302430000
m = re.search(r'<instance_exit world_id="302430000".*?</instance_exit>', txt2, re.DOTALL)
if m:
    template = m.group(0)
    for mid in missing_exits:
        if str(mid) not in txt2:
            new_entry = template.replace('302430000', str(mid))
            # adjust exit coords maybe same
            txt2 = txt2.replace('</instance_exits>', new_entry + '\n</instance_exits>')
            print(f"Added exit for {mid}")
else:
    print("No template found for exit")

BASE2.write_text(txt2, encoding='utf-8')
print("Done")
