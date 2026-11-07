#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_skills/npc_skills.xml"
txt = BASE.read_text(errors='ignore')
# remove 23370-23374
new_txt = re.sub(r'<npcskill skillid="2337[0-4]"[^>]*/>\n', '', txt)
# also remove if they were merged
count_before = txt.count('<npcskill')
count_after = new_txt.count('<npcskill')
print(f"Before {count_before}, after {count_after}, removed {count_before-count_after}")

# For final bosses, we need to add phase skills using existing skills with minhp/maxhp
# We have already generic skills, but we can enhance final bosses with more phases
# Find final bosses (we have 451 entries, but final bosses are subset)
# We'll add extra skills for final bosses

# Parse final boss ids from REAL_84_MOBS where Final in name
REAL_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
final_ids=set()
for line in REAL_FILE.read_text().splitlines():
    if '|' in line and 'Final' in line:
        nid = line.split('|')[0]
        try:
            final_ids.add(int(nid))
        except:
            pass
print(f"Final boss ids {len(final_ids)}: {sorted(list(final_ids))[:10]}")

# For each final boss in npc_skills.xml, add extra phase skills if not already
# We'll insert after <npcskills npcid="ID">
def add_phases(match):
    nid = int(match.group(1))
    content = match.group(2)
    if nid in final_ids:
        # add phase skills using existing skill ids with hp ranges
        extra = '''
        <npcskill skillid="22961" skilllevel="80" probability="30" minhp="75" maxhp="100"/>
        <npcskill skillid="22954" skilllevel="80" probability="25" minhp="50" maxhp="75"/>
        <npcskill skillid="22956" skilllevel="80" probability="25" minhp="25" maxhp="50"/>
        <npcskill skillid="22947" skilllevel="80" probability="20" minhp="0" maxhp="25"/>'''
        # check if already has phase
        if 'minhp="75"' not in content:
            content = extra + content
    return f'<npcskills npcid="{nid}">{content}</npcskills>'

pattern = r'<npcskills npcid="(\d+)">(.*?)</npcskills>'
new_txt2 = re.sub(pattern, add_phases, new_txt, flags=re.DOTALL)

pathlib.Path(str(BASE)+".bak2").write_text(txt, encoding='utf-8')
BASE.write_text(new_txt2, encoding='utf-8')
print(f"Updated final bosses with phases, new size {len(new_txt2)//1024}KB")
