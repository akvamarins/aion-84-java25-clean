#!/usr/bin/env python3
import pathlib, re

print("=== АУДИТ Aion 8.4 Clean ===\n")

# 1. Items
ITEMS_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/items"
total_items=0
for f in ITEMS_BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    total_items += txt.count('<item_template')
print(f"Items: {total_items} (ожидаем 167,208) - {total_items/167208*100:.1f}%")

# 2. NPCs
NPC_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs"
total_npcs=0
for f in NPC_BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    total_npcs += txt.count('<npc_template')
print(f"NPC templates: {total_npcs} (ретейл ~109k)")

# 3. Spawns - check empty maps
SPAWN_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns"
empty_maps=[]
for f in SPAWN_BASE.glob("*.xml"):
    if f.name=='New':
        continue
    txt = f.read_text(errors='ignore')
    cnt = txt.count('<spawn')
    if cnt==0:
        empty_maps.append(f.name)
print(f"Пустые карты спавнов: {len(empty_maps)} - {empty_maps[:10]}")

# 4. Quests
QUEST_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/quest_data"
total_quests=0
for f in QUEST_BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    total_quests += txt.count('<quest_data')
print(f"Quests: {total_quests} (ретейл 13,503) - {total_quests/13503*100:.1f}%")

# 5. Skills
SKILL_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/skills/skill_templates.xml"
txt = SKILL_BASE.read_text(errors='ignore')
total_skills = txt.count('<skill_template')
print(f"Skills: {total_skills} (ретейл 18,167) - {total_skills/18167*100:.1f}%")

# 6. Recipe
RECIPE_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/recipe/recipe_templates.xml"
txt = RECIPE_BASE.read_text(errors='ignore')
total_recipes = txt.count('<recipe_template')
print(f"Recipes: {total_recipes}")

# 7. Drops - check mobs without drops
DROP_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npc_drops"
drop_ids=set()
for f in DROP_BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_drop npc_id="(\d+)"', txt):
        drop_ids.add(int(m.group(1)))
print(f"Mobs with drops: {len(drop_ids)} / {total_npcs} = {len(drop_ids)/total_npcs*100:.1f}%")

# 8. Check for dummy NPCs (hp=1, level=1 etc)
dummy=0
for f in NPC_BASE.glob("*.xml"):
    txt = f.read_text(errors='ignore')
    for m in re.finditer(r'<npc_template npc_id="(\d+)".*?maxHp="1".*?>', txt, re.DOTALL):
        dummy+=1
print(f"Dummy NPCs with HP=1: {dummy}")

# 9. Check maps 8.4
maps_84 = [400080000,800150000,800200000,302430000,302550000,302610000,302620000,800090000,800100000,800110000,800120000,800130000,302760000,302761000]
for mid in maps_84:
    f = SPAWN_BASE / f"{mid}.xml"
    if f.exists():
        txt = f.read_text(errors='ignore')
        cnt = txt.count('<spawn')
        print(f"Map {mid}: {cnt} spawns")
    else:
        print(f"Map {mid}: NO FILE - заглушка!")

# 10. Check chests
CHEST_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/chests/chest_templates.xml"
txt = CHEST_FILE.read_text(errors='ignore')
chest_cnt = txt.count('<chest')
print(f"Chests: {chest_cnt}")

# 11. Check bind points
BIND_FILE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/bind_points/bind_points.xml"
txt = BIND_FILE.read_text(errors='ignore')
bind_cnt = txt.count('<bind_point')
print(f"Bind points: {bind_cnt} (ретейл ~120)")

# 12. Check instance configs?
INSTANCE_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/instances"
if INSTANCE_BASE.exists():
    for f in INSTANCE_BASE.glob("*.xml"):
        print(f"Instance file {f.name} {f.stat().st_size//1024}KB")

print("\n=== ЗАГЛУШКИ ===")
# Find TODO, NOT IMPLEMENTED etc in java
JAVA_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src"
todo_count=0
for p in JAVA_BASE.rglob("*.java"):
    txt = p.read_text(errors='ignore')
    if 'TODO' in txt or 'NOT IMPLEMENTED' in txt or 'STUB' in txt:
        todo_count+=1
print(f"Java files with TODO/NOT IMPLEMENTED/STUB: {todo_count}")

# Check for empty AI
AI_BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npc_templates.xml"
txt = AI_BASE.read_text(errors='ignore')
no_ai = txt.count('ai="dummy"') + txt.count('ai="noaction"')
print(f"NPCs with dummy/noaction AI: {no_ai}")
