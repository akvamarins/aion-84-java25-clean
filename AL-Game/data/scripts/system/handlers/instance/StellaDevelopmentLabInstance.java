package instance;

import com.aionemu.gameserver.instance.handlers.GeneralInstanceHandler;
import com.aionemu.gameserver.instance.handlers.InstanceID;
import com.aionemu.gameserver.model.gameobjects.Npc;
import com.aionemu.gameserver.model.gameobjects.StaticDoor;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.world.WorldMapInstance;
import java.util.Map;

@InstanceID(302550000)
public class StellaDevelopmentLabInstance extends GeneralInstanceHandler {

    private Map<Integer, StaticDoor> doors;
    private int bossKills = 0;

    @Override
    public void onInstanceCreate(WorldMapInstance instance) {
        super.onInstanceCreate(instance);
        doors = instance.getDoors();
    }

    @Override
    public void onDie(Npc npc) {
        int npcId = npc.getObjectTemplate().getTemplateId();
        switch (npcId) {
            case 858112: // Boss 01
            case 858113: // Boss 02
            case 858114: // Boss 03
                bossKills++;
                // Open next door
                if (doors.containsKey(1)) doors.get(1).setOpen(true);
                if (doors.containsKey(2)) doors.get(2).setOpen(true);
                // Spawn chest
                spawn(837975, npc.getX() + 2, npc.getY() + 2, npc.getZ(), (byte) 0);
                break;
            case 858115: // Final Boss 04
                bossKills++;
                // Open all doors
                for (StaticDoor door : doors.values()) {
                    door.setOpen(true);
                }
                // Spawn final treasure chests
                spawn(837975, npc.getX() + 3, npc.getY(), npc.getZ(), (byte) 0);
                spawn(838050, npc.getX() - 3, npc.getY(), npc.getZ(), (byte) 0);
                break;
            // Handle bomb mechanics - despawn after explosion
            case 858161: case 858162: case 858163: case 858164:
                // Bombs - they explode after timer, handled by AI
                break;
        }
    }

    @Override
    public void onEnterInstance(Player player) {
        // Send welcome message
    }

    @Override
    public void onInstanceDestroy() {
        doors.clear();
    }
}
