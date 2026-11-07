package instance;

import com.aionemu.gameserver.instance.handlers.GeneralInstanceHandler;
import com.aionemu.gameserver.instance.handlers.InstanceID;
import com.aionemu.gameserver.model.gameobjects.Npc;
import com.aionemu.gameserver.model.gameobjects.StaticDoor;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.world.WorldMapInstance;
import java.util.Map;

@InstanceID(302620000)
public class StellaDevelopmentLabHardInstance extends GeneralInstanceHandler {

    private Map<Integer, StaticDoor> doors;

    @Override
    public void onInstanceCreate(WorldMapInstance instance) {
        super.onInstanceCreate(instance);
        doors = instance.getDoors();
    }

    @Override
    public void onDie(Npc npc) {
        int npcId = npc.getObjectTemplate().getTemplateId();
        if (npcId == 858128 || npcId == 858129 || npcId == 858130) {
            if (doors.containsKey(1)) doors.get(1).setOpen(true);
            spawn(837975, npc.getX() + 2, npc.getY() + 2, npc.getZ(), (byte) 0);
        } else if (npcId == 858131) {
            for (StaticDoor door : doors.values()) {
                door.setOpen(true);
            }
            spawn(837975, npc.getX() + 3, npc.getY(), npc.getZ(), (byte) 0);
            spawn(838050, npc.getX() - 3, npc.getY(), npc.getZ(), (byte) 0);
        }
    }

    @Override
    public void onInstanceDestroy() {
        doors.clear();
    }
}
