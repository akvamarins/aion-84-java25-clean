#!/usr/bin/env python3
import pathlib
# Fix instance_cooltimes format
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instance_cooltimes/instance_cooltimes.xml"
txt = BASE.read_text(errors='ignore')
# find our added entries that have old format world_id
import re
# old format: <instance_cooltime world_id="..." ent_cool_time="0" max_enter_count="1" ...
# new format should be: <instance_cooltime id="..." worldId="..." race="PC_ALL" ... />
# Let's look at correct format from existing entries
m = re.search(r'<instance_cooltime id="\d+" worldId="\d+"[^>]+/>', txt)
if m:
    print(f"Correct format example: {m.group(0)[:300]}")
else:
    # find any entry
    for line in txt.splitlines()[:20]:
        if 'instance_cooltime' in line:
            print(line[:500])

# We need to replace our 7 added entries with correct format
# Find entries with world_id
old_entries = re.findall(r'<instance_cooltime world_id="(\d+)".*?/>', txt)
print(f"Old format entries to fix: {old_entries}")

# Remove old format entries
txt_new = re.sub(r'\s*<instance_cooltime world_id=".*?/>', '', txt)

# Add correct format for our maps
maps_to_add = [302620000,800090000,800100000,800110000,800120000,800130000,400080000]
for mid in maps_to_add:
    # create correct entry based on template of 302430000 if exists in new format
    # Let's find 302430000 in new format
    m = re.search(r'<instance_cooltime id="302430000"[^>]+/>', txt)
    if m:
        template = m.group(0)
        new_entry = template.replace('302430000', str(mid))
        # replace id also? id should be same as worldId for simplicity
        # Ensure id attribute matches mid
        new_entry = re.sub(r'id="\d+"', f'id="{mid}"', new_entry)
        new_entry = re.sub(r'worldId="\d+"', f'worldId="{mid}"', new_entry)
        txt_new = txt_new.replace('</instance_cooltimes>', f'    {new_entry}\n</instance_cooltimes>')
        print(f"Added correct cooltime for {mid}")
    else:
        # fallback generic correct format
        new_entry = f'    <instance_cooltime id="{mid}" worldId="{mid}" race="PC_ALL" delayHours="0" maxEnterCount="99" entCoolTime="0" canEnterMentor="false" canEnterMentee="false" entDp="0" type="NONE"/>\n'
        txt_new = txt_new.replace('</instance_cooltimes>', new_entry + '</instance_cooltimes>')
        print(f"Added fallback cooltime for {mid}")

BASE.write_text(txt_new, encoding='utf-8')
print("Fixed instance_cooltimes.xml")
