package com.aionemu.gameserver.network.aion.clientpackets;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;
import com.aionemu.gameserver.services.drop.DropService;

/** Handles the captured one-byte 8.6 close-loot request. */
public class CM_AION84_CLOSE_LOOT extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_AION84_CLOSE_LOOT.class);

	private int action;

	public CM_AION84_CLOSE_LOOT(int opcode, State state, State... restStates) {
		super(opcode, state, restStates);
	}

	@Override
	protected void readImpl() {
		action = readC();
	}

	@Override
	protected void runImpl() {
		Player player = getConnection().getActivePlayer();
		if (player == null) {
			return;
		}

		int lootNpcId = player.getLootingNpcOid();
		log.info("[AION84-LOOT] close request player={} action={} targetObjectId={}",
			player.getName(), action, lootNpcId);
		if (lootNpcId != 0) {
			DropService.getInstance().closeDropList(player, lootNpcId);
		}
	}
}
