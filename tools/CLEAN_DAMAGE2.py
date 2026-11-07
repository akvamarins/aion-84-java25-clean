#!/usr/bin/env python3
import pathlib, subprocess, os, re, shutil
base = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills"
# Check both files for damage
for f in base.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    if "<damage" in txt:
        print(f"{f.name}: HAS damage, size {len(txt)}")
        # count
        cnt = txt.count("<damage")
        print(f"  count {cnt}")
    else:
        print(f"{f.name}: no damage")

# Also check skill_templates.xml after our removal
p = base / "skill_templates.xml"
txt = p.read_text(errors='ignore')
cnt = txt.count("<damage")
print(f"\nskill_templates.xml now has {cnt} damage tags")

# Remove from 84_NEW as well
p2 = base / "skill_templates_84_NEW.xml"
txt2 = p2.read_text(errors='ignore')
cnt2 = txt2.count("<damage")
print(f"skill_templates_84_NEW.xml has {cnt2} damage tags")
if cnt2>0:
    # Remove test skills same way
    original_len = len(txt2)
    pattern = r'<skill_template skill_id="66(4[8-9]|5[0-4]|18|19|20)"[^>]*>.*?</skill_template>\s*'
    txt2_new = re.sub(pattern, '', txt2, flags=re.DOTALL)
    pattern2 = r'<skill_template[^>]*name="Re_Test_Skill[^"]*"[^>]*>.*?</skill_template>\s*'
    txt2_new = re.sub(pattern2, '', txt2_new, flags=re.DOTALL)
    pattern3 = r'<skill_template[^>]*name="TEST_Blending[^"]*"[^>]*>.*?</skill_template>\s*'
    txt2_new = re.sub(pattern3, '', txt2_new, flags=re.DOTALL)
    pattern4 = r'<skill_template[^>]*name="Test_P_Provoker[^"]*"[^>]*>.*?</skill_template>\s*'
    txt2_new = re.sub(pattern4, '', txt2_new, flags=re.DOTALL)
    p2.write_text(txt2_new, encoding='utf-8')
    print(f"Cleaned 84_NEW.xml, removed {original_len - len(txt2_new)} chars, now {txt2_new.count('<damage')} damage left")

# Clean cache
cache = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/cache"
if cache.exists():
    shutil.rmtree(cache)
    print("Cache cleared")
