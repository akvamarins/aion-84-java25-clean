package com.aionemu.gameserver.network.aion.clientpackets;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.model.gameobjects.Npc;
import com.aionemu.gameserver.model.gameobjects.VisibleObject;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;
import com.aionemu.gameserver.services.drop.DropService;

/** Handles the captured empty 8.6 loot-open request against the current target. */
public class CM_AION84_START_LOOT extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_AION84_START_LOOT.class);

	public CM_AION84_START_LOOT(int opcode, State state, State... restStates) {
		super(opcode, state, restStates);
	}

	@Override
	protected void readImpl() {
		// The captured 0x02F9 loot-open request has an empty body.
	}

	@Override
	protected void runImpl() {
		Player player = getConnection().getActivePlayer();
		if (player == null) {
			return;
		}

		VisibleObject target = player.getTarget();
		if (target instanceof Npc) {
			Npc npc = (Npc) target;
			log.info("[AION84-LOOT] open request player={} targetObjectId={} npcId={} dead={}",
				player.getName(), npc.getObjectId(), npc.getNpcId(), npc.getLifeStats().isAlreadyDead());
			DropService.getInstance().requestDropList(player, npc.getObjectId());
		}
	}
}
