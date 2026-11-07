#!/usr/bin/env python3
import pathlib, re
# update HP for all boss templates
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/*.xml"):
    txt = p.read_text(errors='ignore')
    original = txt
    # pattern for Final bosses
    # we need to update maxHp based on name_desc containing Final, Boss_3rd, etc.
    # Use regex that captures npc_template with name_desc and stats maxHp
    def repl(m):
        full = m.group(0)
        name_desc = m.group(2)
        hp = m.group(3)
        if 'Final' in name_desc:
            return full.replace(f'maxHp="{hp}"', 'maxHp="500000000"')
        elif 'Boss_3rd' in name_desc:
            return full.replace(f'maxHp="{hp}"', 'maxHp="300000000"')
        elif 'Boss_2nd' in name_desc:
            return full.replace(f'maxHp="{hp}"', 'maxHp="250000000"')
        elif 'Boss_1st' in name_desc:
            return full.replace(f'maxHp="{hp}"', 'maxHp="200000000"')
        elif 'Boss' in name_desc:
            # generic boss 150M
            if int(hp) < 100000000:
                return full.replace(f'maxHp="{hp}"', 'maxHp="150000000"')
        return full

    pattern = r'(<npc_template npc_id="\d+"[^>]*name_desc="([^"]*)"[^>]*>.*?<stats[^>]*maxHp="(\d+)"[^>]*>)'
    new_txt = re.sub(pattern, repl, txt, flags=re.DOTALL)
    if new_txt != original:
        p.write_text(new_txt, encoding='utf-8')
        print(f"Updated {p.name}")
