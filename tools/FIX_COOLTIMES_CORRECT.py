#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.[STRIPPED 70 bytes].xml"
txt = BASE.read_text(errors='ignore')

# Remove our previously added fallback entries (they have our maps)
txt = re.sub(r'\s*<instance_cooltime id="302620000".*?/>', '', txt, flags=re.DOTALL)
txt = re.sub(r'\s*<instance_cooltime id="8000\d+".*?/>', '', txt, flags=re.DOTALL)
txt = re.sub(r'\s*<instance_cooltime id="400080000".*?/>', '', txt, flags=re.DOTALL)

# Now add correct entries for each map
maps = [302620000,800090000,800100000,800110000,800120000,800130000,400080000]
for mid in maps:
    # create proper entry
    entry = f'''
  <instance_cooltime race="PC_ALL" worldId="{mid}" id="{mid}">
    <type>DAILY</type>
    <ent_cool_time>0</ent_cool_time>
    <indun_type>NORMAL</indun_type>
    <max_member_light>6</max_member_light>
    <max_member_dark>6</max_member_dark>
    <enter_min_level_light>80</enter_min_level_light>
    <enter_min_level_dark>80</enter_min_level_dark>
    <can_enter_mentor>false</can_enter_mentor>
    <maxcount>99</maxcount>
    <sync_id>{mid}</sync_id>
  </instance_cooltime>
'''
    txt = txt.replace('</instance_cooltimes>', entry + '\n</instance_cooltimes>')

BASE.write_text(txt, encoding='utf-8')
print("Added correct cooltime entries")
# validate
import xml.etree.ElementTree as ET
try:
    ET.parse(str(BASE))
    print("XML OK")
except Exception as e:
    print(f"BAD: {e}")
