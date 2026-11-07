#!/usr/bin/env python3
import pathlib, re
for p in pathlib.Path.home().glob("Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/*.xml"):
    txt = p.read_text(errors='ignore')
    original = txt
    # for bosses, change ai="general" to ai="boss" if name_desc contains Boss or Final
    def repl(m):
        full = m.group(0)
        name_desc = m.group(2)
        ai = m.group(3)
        if 'Boss' in name_desc or 'Final' in name_desc:
            if ai == 'general':
                return full.replace(f'ai="{ai}"', 'ai="boss"')
        return full
    pattern = r'(<npc_template npc_id="\d+"[^>]*name_desc="([^"]*)"[^>]*ai="([^"]*)"[^>]*>)'
    new_txt = re.sub(pattern, repl, txt)
    if new_txt != original:
        p.write_text(new_txt, encoding='utf-8')
        print(f"Updated AI in {p.name}")
