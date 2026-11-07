#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/bind_points/bind_points.xml"
txt = BASE.read_text(errors='ignore')
# add LDF9 bind points before </bind_points>
new_entries = '''
    <!-- Aphsaranta LDF9 - added 8.4 -->
    <bind_point name="LDF9_OP_Binding_stone_L" npcid="837757" price="200"/>
    <bind_point name="LDF9_OP_Binding_stone_D" npcid="837758" price="200"/>
    <bind_point name="LDF9_N_Binding_stone_L" npcid="837759" price="200"/>
    <bind_point name="LDF9_N_Binding_stone_D" npcid="837760" price="200"/>
    <bind_point name="LDF9_MainOP_Binding_stone_L" npcid="837799" price="200"/>
    <bind_point name="LDF9_MainOP_Binding_stone_D" npcid="837800" price="200"/>
    <bind_point name="LDF9_SZ_I_OP_Binding_stone_L" npcid="837801" price="200"/>
    <bind_point name="LDF9_SZ_I_OP_Binding_stone_D" npcid="837802" price="200"/>
'''
if 'LDF9_OP_Binding_stone_L' not in txt:
    txt = txt.replace('</bind_points>', new_entries + '\n</bind_points>')
    BASE.write_text(txt, encoding='utf-8')
    print("Added LDF9 bind points")
else:
    print("Already exists")
print(f"Total now {txt.count('<bind_point')}")
