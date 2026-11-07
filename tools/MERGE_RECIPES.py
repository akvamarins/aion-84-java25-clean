#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/recipe/recipe_templates.xml"
NEW = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/recipe/recipe_templates_84_APHSAR.xml"

old_txt = BASE.read_text(errors='ignore')
new_txt = NEW.read_text(errors='ignore')

# extract recipes from new file (inside <recipe_templates>...</recipe_templates>)
import re
new_recipes = re.findall(r'<recipe_template.*?</recipe_template>', new_txt, re.DOTALL)
print(f"New recipes {len(new_recipes)}")

# append before </recipe_templates>
if '</recipe_templates>' in old_txt:
    insert = "\n".join(new_recipes) + "\n</recipe_templates>"
    final = old_txt.replace('</recipe_templates>', insert)
    # backup
    pathlib.Path(str(BASE)+".bak").write_text(old_txt, encoding='utf-8')
    BASE.write_text(final, encoding='utf-8')
    print(f"Appended {len(new_recipes)} to recipe_templates.xml, old size {len(old_txt)//1024}KB new {len(final)//1024}KB")
else:
    print("No closing tag")
