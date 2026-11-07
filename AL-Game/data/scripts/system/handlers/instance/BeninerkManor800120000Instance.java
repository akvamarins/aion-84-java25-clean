package instance;

import com.aionemu.gameserver.instance.handlers.GeneralInstanceHandler;
import com.aionemu.gameserver.instance.handlers.InstanceID;
import com.aionemu.gameserver.model.gameobjects.Npc;
import com.aionemu.gameserver.model.gameobjects.StaticDoor;
import com.aionemu.gameserver.world.WorldMapInstance;
import java.util.Map;

@InstanceID(800120000)
public class BeninerkManor800120000Instance extends GeneralInstanceHandler {

    private Map<Integer, StaticDoor> doors;

    @Override
    public void onInstanceCreate(WorldMapInstance instance) {
        super.onInstanceCreate(instance);
        doors = instance.getDoors();
    }

    @Override
    public void onDie(Npc npc) {
        int npcId = npc.getObjectTemplate().getTemplateId();
        // Beninerk final bosses - open doors and spawn chests
        if (npcId == 856500 || npcId == 856501 || npcId == 856502 || npcId == 858500) {
            for (StaticDoor door : doors.values()) {
                door.setOpen(true);
            }
            // Spawn Stella Box and Dragon Altar Boom Box
            spawn(731941, npc.getX() + 2, npc.getY(), npc.getZ(), (byte) 0);
            spawn(731942, npc.getX() - 2, npc.getY(), npc.getZ(), (byte) 0);
            spawn(662128, npc.getX(), npc.getY() + 2, npc.getZ(), (byte) 0);
        }
    }

    @Override
    public void onInstanceDestroy() {
        if (doors != null) doors.clear();
    }
}
