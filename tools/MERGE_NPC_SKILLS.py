#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_skills/npc_skills.xml"
NEW = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_skills/npc_skills_84_BOSSES.xml"

old_txt = BASE.read_text(errors='ignore')
new_txt = NEW.read_text(errors='ignore')

new_skills = re.findall(r'<npcskills.*?</npcskills>', new_txt, re.DOTALL)
print(f"New skills {len(new_skills)}")

if '</npc_skill_templates>' in old_txt:
    insert = "\n".join(new_skills) + "\n</npc_skill_templates>"
    final = old_txt.replace('</npc_skill_templates>', insert)
    pathlib.Path(str(BASE)+".bak").write_text(old_txt, encoding='utf-8')
    BASE.write_text(final, encoding='utf-8')
    print(f"Merged {len(new_skills)} into npc_skills.xml, old {len(old_txt)//1024}KB new {len(final)//1024}KB")
