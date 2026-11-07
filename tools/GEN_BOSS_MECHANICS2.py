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

def gen_skills(nid, name):
    is_final = 'Final' in name
    is_boss = 'Boss' in name
    is_named = 'Named' in name or 'Nmd' in name
    
    skills=[]
    if is_final:
        skills.append((23370, 80, 25, 100, 100))
        skills.append((23371, 80, 20, 75, 100))
        skills.append((23372, 80, 20, 50, 75))
        skills.append((23373, 80, 15, 25, 50))
        skills.append((23374, 80, 15, 0, 25))
        skills.append((22961, 80, 30, 0, 100))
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

# increase HP for final bosses
NPC_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
for f in NPC_BASE.glob("npc_templates_84*.xml"):
    txt = f.read_text(errors='ignore')
    original = txt
    # replace maxHp based on name_desc containing Final etc
    def repl(m):
        full = m.group(0)
        name_desc = m.group(2)
        hp = m.group(3)
        if 'Final' in name_desc:
            return full.replace(f'maxHp="{hp}"', 'maxHp="500000000"')
        elif 'Boss_3rd' in name_desc or 'Boss_2nd' in name_desc:
            return full.replace(f'maxHp="{hp}"', 'maxHp="300000000"')
        elif 'Boss_1st' in name_desc:
            return full.replace(f'maxHp="{hp}"', 'maxHp="200000000"')
        return full
    pattern = r'(<npc_template npc_id="\d+"[^>]*name_desc="([^"]*)"[^>]*>.*?<stats[^>]*maxHp="(\d+)"[^>]*>)'
    new_txt = re.sub(pattern, repl, txt, flags=re.DOTALL)
    if new_txt != original:
        f.write_text(new_txt, encoding='utf-8')
        print(f"Updated HP in {f.name}")
