package com.aionemu.gameserver.network.aion.clientpackets;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;
import com.aionemu.gameserver.services.drop.DropService;

/** Handles 8.6 loot-item requests, whose index is sent as a DWORD. */
public class CM_AION84_LOOT_ITEM_DWORD extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_AION84_LOOT_ITEM_DWORD.class);

	private int targetObjectId;
	private int itemIndex;

	public CM_AION84_LOOT_ITEM_DWORD(int opcode, State state, State... restStates) {
		super(opcode, state, restStates);
	}

	@Override
	protected void readImpl() {
		targetObjectId = readD();
		itemIndex = readD();
	}

	@Override
	protected void runImpl() {
		Player player = getConnection().getActivePlayer();
		if (player == null) {
			return;
		}
		log.info("[AION84-LOOT] take item request player={} targetObjectId={} itemIndex={}",
			player.getName(), targetObjectId, itemIndex);
		DropService.getInstance().requestDropItem(player, targetObjectId, itemIndex);
	}
}
