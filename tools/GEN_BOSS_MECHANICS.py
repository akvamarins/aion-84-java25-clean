#!/usr/bin/env python3
import pathlib, re
# load real mobs
REAL_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/REAL_84_MOBS.txt"
bosses=[]
for line in REAL_FILE.read_text().splitlines():
    if '|' not in line:
        continue
    nid,name = line.split('|',1)
    if 'Boss' in name or 'BOSS' in name or 'Named' in name or 'Nmd' in name or 'Chief' in name:
        bosses.append((int(nid), name))

print(f"Bosses found {len(bosses)}")
for nid,name in bosses[:20]:
    print(nid,name)

# define skill sets by instance
# Prometun final bosses: 650025, 650026 etc
# We'll assign skills based on rank
# For all bosses, assign generic high damage skills

# skill templates: using existing skills from npc_skills.xml sample
# Let's use skills: 22961, 22954, 22956, 22947, 22924, 23000+ etc
# For final bosses, add more skills

def gen_skills(nid, name):
    is_final = 'Final' in name
    is_boss = 'Boss' in name
    is_named = 'Named' in name or 'Nmd' in name
    
    skills=[]
    if is_final:
        # final boss: many skills, high probability, phases
        skills.append((23370, 80, 25, 100, 100))  # aoe
        skills.append((23371, 80, 20, 75, 100))
        skills.append((23372, 80, 20, 50, 75))
        skills.append((23373, 80, 15, 25, 50))
        skills.append((23374, 80, 15, 0, 25))
        skills.append((22961, 80, 30, 0, 100))  # generic
        skills.append((22954, 80, 25, 0, 100))
        skills.append((22956, 80, 20, 0, 100))
        skills.append((20900, 80, 10, 0, 100))
    elif is_boss:
        skills.append((22961, 80, 20, 0, 100))
        skills.append((22954, 80, 20, 0, 100))
        skills.append((22956, 80, 15, 0, 100))
        skills.append((22947, 80, 15, 50, 100))
        skills.append((22924, 80, 10, 0, 50))
    elif is_named:
        skills.append((22961, 80, 15, 0, 100))
        skills.append((22954, 80, 15, 0, 100))
        skills.append((17542, 80, 10, 0, 100))
    
    # format: (skillid, level, prob, minhp, maxhp)
    return skills

out_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_skills/npc_skills_84_BOSSES.xml"
lines=['<?xml version="1.0" encoding="UTF-8"?>','<npc_skill_templates>']
for nid,name in sorted(bosses):
    skills = gen_skills(nid,name)
    if not skills:
        continue
    lines.append(f'    <npcskills npcid="{nid}">')
    for skillid, lvl, prob, minhp, maxhp in skills:
        if minhp==0 and maxhp==100:
            lines.append(f'        <npcskill skillid="{skillid}" skilllevel="{lvl}" probability="{prob}"/>')
        else:
            lines.append(f'        <npcskill skillid="{skillid}" skilllevel="{lvl}" probability="{prob}" minhp="{minhp}" maxhp="{maxhp}"/>')
    lines.append(f'    </npcskills>')
lines.append('</npc_skill_templates>')
out_path.write_text("\n".join(lines), encoding='utf-8')
print(f"Wrote {len(bosses)} boss skill entries to {out_path}")

# also need to increase HP for final bosses to 500M
NPC_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
# we have our custom npc templates, we can update them
for f in NPC_BASE.glob("npc_templates_84*.xml"):
    txt = f.read_text(errors='ignore')
    # increase hp for final bosses
    # find bosses with Final in name_desc and increase hp
    def repl_final(m):
        # m is <npc_template ... maxHp="...">
        # we need to parse
        full = m.group(0)
        # check if Final in it
        if 'Final' in full:
            # replace maxHp
            full = re.sub(r'maxHp="\d+"', 'maxHp="500000000"', full)
        elif 'Boss_3rd' in full or 'Boss_2nd' in full:
            full = re.sub(r'maxHp="\d+"', 'maxHp="300000000"', full)
        elif 'Boss_1st' in full:
            full = re.sub(r'maxHp="\d+"', 'maxHp="200000000"', full)
        return full

    new_txt = re.sub(r'<npc_template[^>]*>.*?<stats[^>]*maxHp="\d+"[^>]*>.*?</stats>', repl_final, txt, flags=re.DOTALL)
    # Actually simpler: replace maxHp for those with BOSS rank and Final in name_desc
    # Let's do regex for each template
    updated=0
    def update_template(match):
        nonlocal updated
        nid = match.group(1)
        name_desc = match.group(2)
        hp = match.group(3)
        # find if final
        if 'Final' in name_desc:
            new_hp = "500000000"
            updated+=1
            return match.group(0).replace(f'maxHp="{hp}"', f'maxHp="{new_hp}"')
        elif 'Boss_3rd' in name_desc or 'Boss_2nd' in name_desc:
            new_hp = "300000000"
            updated+=1
            return match.group(0).replace(f'maxHp="{hp}"', f'maxHp="{new_hp}"')
        return match.group(0)

    pattern = r'<npc_template npc_id="(\d+)"[^>]*name_desc="([^"]*)"[^>]*>.*?<stats[^>]*maxHp="(\d+)"'
    # use re.DOTALL
    new_txt = re.sub(pattern, update_template, txt, flags=re.DOTALL)
    if updated>0:
        f.write_text(new_txt, encoding='utf-8')
        print(f"Updated {updated} in {f.name}")
