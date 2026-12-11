package com.aionemu.gameserver.network.aion.clientpackets;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.network.aion.AionConnection;
import com.aionemu.gameserver.network.aion.AionConnection.State;

/**
 * Observed Aion 8.6 zero-body packet 0x015C immediately after map load.
 * Its timing and shape match the map-ready transition; that interpretation is
 * still a hypothesis until the client renders the player after this handler.
 */
public final class CM_AION86_LEVEL_READY extends CM_LEVEL_READY {

	private static final Logger log = LoggerFactory.getLogger(CM_AION86_LEVEL_READY.class);
	private int payloadLength;

	public CM_AION86_LEVEL_READY(int opcode, State state) {
		super(opcode, state);
	}

	@Override
	protected void readImpl() {
		payloadLength = getRemainingBytes();
		if (payloadLength > 0) {
			readB(payloadLength);
		}
	}

	@Override
	protected void runImpl() {
		AionConnection connection = getConnection();
		Player player = connection.getActivePlayer();
		if (payloadLength != 0 || player == null) {
			log.warn("[AION86-WORLD] Ignoring inferred map-ready 0x015C with bodyLength={} playerPresent={}",
				payloadLength, player != null);
			return;
		}

		log.info("[AION86-WORLD] Inferred map-ready 0x015C for player {} (objectId={}); running world-finalization handler",
			player.getName(), player.getObjectId());
		super.runImpl();
		log.info("[AION86-WORLD] World-finalization handler completed for player {}", player.getName());
	}
}
