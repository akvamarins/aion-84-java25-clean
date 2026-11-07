#!/usr/bin/env python3
import pathlib, shutil
src = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools/StellaLabHandler.java"
dst = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/instance/StellaDevelopmentLabInstance.java"
shutil.copy(src, dst)
print(f"Copied to {dst}")

# Create Easy and Hard variants
for mapId, className in [(302610000, "StellaDevelopmentLabEasyInstance"), (302620000, "StellaDevelopmentLabHardInstance")]:
    content = f'''package instance;

import com.aionemu.gameserver.instance.handlers.GeneralInstanceHandler;
import com.aionemu.gameserver.instance.handlers.InstanceID;
import com.aionemu.gameserver.model.gameobjects.Npc;
import com.aionemu.gameserver.model.gameobjects.StaticDoor;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.world.WorldMapInstance;
import java.util.Map;

@InstanceID({mapId})
public class {className} extends GeneralInstanceHandler {{

    private Map<Integer, StaticDoor> doors;

    @Override
    public void onInstanceCreate(WorldMapInstance instance) {{
        super.onInstanceCreate(instance);
        doors = instance.getDoors();
    }}

    @Override
    public void onDie(Npc npc) {{
        int npcId = npc.getObjectTemplate().getTemplateId();
        if (npcId == 858128 || npcId == 858129 || npcId == 858130) {{
            if (doors.containsKey(1)) doors.get(1).setOpen(true);
            spawn(837975, npc.getX() + 2, npc.getY() + 2, npc.getZ(), (byte) 0);
        }} else if (npcId == 858131) {{
            for (StaticDoor door : doors.values()) {{
                door.setOpen(true);
            }}
            spawn(837975, npc.getX() + 3, npc.getY(), npc.getZ(), (byte) 0);
            spawn(838050, npc.getX() - 3, npc.getY(), npc.getZ(), (byte) 0);
        }}
    }}

    @Override
    public void onInstanceDestroy() {{
        doors.clear();
    }}
}}
'''
    dst2 = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/instance/{className}.java"
    dst2.write_text(content, encoding='utf-8')
    print(f"Created {dst2}")

# Beninerk handlers for 800090000-800130000
for mapId in [800090000,800100000,800110000,800120000,800130000]:
    className = f"BeninerkManor{mapId}Instance"
    content = f'''package instance;

import com.aionemu.gameserver.instance.handlers.GeneralInstanceHandler;
import com.aionemu.gameserver.instance.handlers.InstanceID;
import com.aionemu.gameserver.model.gameobjects.Npc;
import com.aionemu.gameserver.model.gameobjects.StaticDoor;
import com.aionemu.gameserver.world.WorldMapInstance;
import java.util.Map;

@InstanceID({mapId})
public class {className} extends GeneralInstanceHandler {{

    private Map<Integer, StaticDoor> doors;

    @Override
    public void onInstanceCreate(WorldMapInstance instance) {{
        super.onInstanceCreate(instance);
        doors = instance.getDoors();
    }}

    @Override
    public void onDie(Npc npc) {{
        int npcId = npc.getObjectTemplate().getTemplateId();
        // Beninerk final bosses - open doors and spawn chests
        if (npcId == 856500 || npcId == 856501 || npcId == 856502 || npcId == 858500) {{
            for (StaticDoor door : doors.values()) {{
                door.setOpen(true);
            }}
            // Spawn Stella Box and Dragon Altar Boom Box
            spawn(731941, npc.getX() + 2, npc.getY(), npc.getZ(), (byte) 0);
            spawn(731942, npc.getX() - 2, npc.getY(), npc.getZ(), (byte) 0);
            spawn(662128, npc.getX(), npc.getY() + 2, npc.getZ(), (byte) 0);
        }}
    }}

    @Override
    public void onInstanceDestroy() {{
        if (doors != null) doors.clear();
    }}
}}
'''
    dst3 = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/scripts/system/handlers/instance/{className}.java"
    dst3.write_text(content, encoding='utf-8')
    print(f"Created {dst3}")
