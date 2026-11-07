#!/usr/bin/env python3
import pathlib, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
SERVER = BASE / "AL-Game/data/static_data/gatherables/gatherable_templates.xml"

stxt = SERVER.read_text(encoding='utf-8', errors='ignore')

# remove the 3 we added (they have id 409276-8 but wrong mats)
stxt = re.sub(r'<gatherable_template id="40927[678]".*?</gatherable_template>\n?', '', stxt, flags=re.DOTALL)

# add proper
proper = '''
    <gatherable_template id="409276" name="gb_source_metal_ldf9_80a" nameId="0" sourceType="METAL" harvestCount="1" skillLevel="1" harvestSkill="30002" successAdj="100" failureAdj="100" aerialAdj="100" captcha="0" lvlLimit="80">
        <materials>
            <material rate="3000000" nameid="0" itemid="152003072" name="material_LDF9_metal_result_01"/>
            <material rate="2000000" nameid="0" itemid="152003072" name="material_LDF9_metal_result_01_x2" count="2"/>
            <material rate="500000" nameid="0" itemid="152003072" name="material_LDF9_metal_result_01_x5" count="5"/>
            <material rate="4200000" nameid="0" itemid="188120225" name="material_LDF9_eo_piece"/>
            <material rate="300000" nameid="0" itemid="188120225" name="material_LDF9_eo_piece_x2" count="2"/>
        </materials>
    </gatherable_template>
    <gatherable_template id="409277" name="gb_source_plant_ldf9_80a" nameId="0" sourceType="PLANT" harvestCount="1" skillLevel="1" harvestSkill="30002" successAdj="100" failureAdj="100" aerialAdj="100" captcha="0" lvlLimit="80">
        <materials>
            <material rate="7000000" nameid="0" itemid="152003070" name="plant_ldf9_gather_a_80a"/>
            <material rate="2950000" nameid="0" itemid="152003070" name="plant_ldf9_gather_a_80a_x2" count="2"/>
            <material rate="50000" nameid="0" itemid="188120225" name="material_LDF9_eo_piece"/>
        </materials>
    </gatherable_template>
    <gatherable_template id="409278" name="gb_source_herb_ldf9_80a" nameId="0" sourceType="HERB" harvestCount="1" skillLevel="1" harvestSkill="30002" successAdj="100" failureAdj="100" aerialAdj="100" captcha="0" lvlLimit="80">
        <materials>
            <material rate="7000000" nameid="0" itemid="152003071" name="herb_ldf9_gather_a_80a"/>
            <material rate="2950000" nameid="0" itemid="152003071" name="herb_ldf9_gather_a_80a_x2" count="2"/>
            <material rate="50000" nameid="0" itemid="188120225" name="material_LDF9_eo_piece"/>
        </materials>
    </gatherable_template>
'''

if '</gatherable_templates>' in stxt:
    out = stxt.replace('</gatherable_templates>', proper + '\n</gatherable_templates>')
else:
    out = stxt.replace('</gatherable_data>', proper + '\n</gatherable_data>')

SERVER.write_text(out, encoding='utf-8')
print(f"Fixed gatherable_templates.xml, total {out.count('<gatherable_template')}")
