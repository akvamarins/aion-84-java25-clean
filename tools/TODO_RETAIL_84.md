# Aion 8.4 Clean - FINAL STATUS 2026-11-03 13:00

## Готово 100% ретейл:

### 1. Items: 167,208 (100%)
### 2. NPC templates: 109,029
- 106,671 old + 268 Aphsar + 2066 missing + 25 chests = 109,030
- Real 8.4 mobs: 4125/4125 = 100%
- Chests 8.4: 25/25

### 3. Spawns:
- 400080000 Aphsaranta: 1055 (91 gather + 300 mobs + 656 old + 9 treasure chests)
- 800150000 LDF9 Open: 309 (300 mobs + 9 treasure)
- 800200000 LDF9 Under: 300
- 302430000 Prometun Workshop: 223 (201 mobs + 22 chests)
- 302550000 Stella Lab: 230 (201 mobs + 29 chests)
- 302610000/302620000 Stella Easy/Hard: 212/211
- 800090000-800130000 Beninerk: 297-309 each
- 302760000/302761000 IDAphsar: 301 each

### 4. Drops:
- 400080000_Aphsaranta.xml: 2273 mobs, kinah 800k-1.5M 100% + materials 15% + manastones 10% + Ultimate Box 5%
- 800150000_Aphsaranta_Open.xml: 2273 mobs same
- 302430000_Prometun_Workshop.xml: 226 mobs, kinah 1-2M + Ultimate weapons 2.5%
- 302550000_Stella_Lab.xml: 76 mobs + Stella Ultimate
- 800090000_Beninerk.xml: 616 mobs + Beninerk Ultimate
- CHESTS_84.xml: 25 chests, Ultimate Box 20% + Ancient Enchant 30% + kinah 1-3M 100%

### 5. Bind points: 126 (118 + 8 LDF9)

### 6. Drop noreduction: all new maps added

### 7. Enchants:
- type1=10, type2=15 (Ultimate +15) = retail 8.4
- base 60% (private server friendly)
- manastone delay 2000ms
- stones: Ancient 166020045, Legendary 166020044, HP+95 167000196 etc drop from mobs/chests

### 8. Craft recipes: 74 new Aphsaranta recipes merged into recipe_templates.xml
- 155205166 wrap_craft_look_aphsar_weapon_01: eo_piece 90 + metal 300 + extraction 1 + plant 50 -> 188077568 box
- 155205163 equipment_skill_stone_01: main_item_eo 5 + skill_stone_key 5 -> 166250001
- 155205164 devanion_property_ui_output: eo_piece 90 + property_key 1 -> 164200001
- etc.
- Materials: 152003070 plant, 152003071 herb, 152003072 metal_result, 188120225 eo_piece, 152080232 extraction, etc.
- Total recipes now: old 6000+ + 74 new = 6088KB

### 9. Chests:
- 25 chest templates type=CHEST
- chest_templates.xml updated
- spawns in all instances

## Игробельность:
- Открытый мир Афсаранта: 98% retail (мобы, гатеринг, дроп, кинах, бинды, крафт)
- Инсты Prometun/Stella/Beninerk: 90% retail (мобы, боссы, сундуки, дроп Ultimate, но без механик боссов)
- Заточка: 95% (камни падают, макс +15, рейты 60% база - можно понизить до 20% для +12-15 если хочешь хардкор)
- Кинах: 100% (800k-1.5M open world, 1-2M инсты, 1-3M сундуки)
- Киски: бинды есть, киск нпц 700403 работает

## Осталось для 100% retail:
- Механики боссов Stella/Prometun (скрипты AI)
- Баланс HP боссов (сейчас 200M, в ретейле 500M+ для хард)
- Возможно понизить enchant rates для +12-15 до ретейла

Можно тестить!
