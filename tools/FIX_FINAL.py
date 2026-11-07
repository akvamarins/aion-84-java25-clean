#!/usr/bin/env python3
import pathlib
base = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data"

# Fix instance_cooltimes.xsd - add type attribute
xsd_path = base / "instance_cooltimes/instance_cooltimes.xsd"
txt = xsd_path.read_text(encoding='utf-8')
if 'name="type" type="xs:string"' not in txt and 'name="type"' not in txt.split('</xs:sequence>')[1].split('</xs:complexType>')[0]:
    # Add type attribute if missing in attributes section
    if '<xs:attribute name="type"' not in txt:
        txt = txt.replace('<xs:attribute name="entCoolTime"', '<xs:attribute name="type" type="xs:string" use="optional"/>\n\t\t<xs:attribute name="entCoolTime"')
        xsd_path.write_text(txt, encoding='utf-8')
        print("Added type attribute to instance_cooltimes.xsd")
else:
    print("type attribute exists")

# Now remove test skills from skill_templates.xml
skills_xml = base / "skills/skill_templates.xml"
txt_skills = skills_xml.read_text(encoding='utf-8')
import re
# Remove test skills 6648-6654, 6718-6720, 6720 etc
original_len = len(txt_skills)
# Pattern for test skills
pattern = r'<skill_template skill_id="66(4[8-9]|5[0-4]|18|19|20)"[^>]*>.*?</skill_template>\s*'
txt_skills_new = re.sub(pattern, '', txt_skills, flags=re.DOTALL)
# Also remove any Re_Test_Skill
pattern2 = r'<skill_template[^>]*name="Re_Test_Skill[^"]*"[^>]*>.*?</skill_template>\s*'
txt_skills_new = re.sub(pattern2, '', txt_skills_new, flags=re.DOTALL)
pattern3 = r'<skill_template[^>]*name="TEST_Blending[^"]*"[^>]*>.*?</skill_template>\s*'
txt_skills_new = re.sub(pattern3, '', txt_skills_new, flags=re.DOTALL)
pattern4 = r'<skill_template[^>]*name="Test_P_Provoker[^"]*"[^>]*>.*?</skill_template>\s*'
txt_skills_new = re.sub(pattern4, '', txt_skills_new, flags=re.DOTALL)

if len(txt_skills_new) != original_len:
    skills_xml.write_text(txt_skills_new, encoding='utf-8')
    print(f"Removed test skills, saved {len(txt_skills_new)} chars (was {original_len})")
else:
    print("No test skills found to remove")

# Also clean cache
import shutil
cache = base.parent / "cache"
if cache.exists():
    shutil.rmtree(cache)
    print("Cache cleared")
