package com.aionemu.gameserver.network.aion.clientpackets;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;

/**
 * Captured Aion 8.6 in-game heartbeat: active object ID followed by the
 * client's six-byte MAC address. The server's ten-minute idle checker only
 * recognizes handled ping packets, so this packet refreshes that timer.
 */
public final class CM_AION86_KEEPALIVE extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_AION86_KEEPALIVE.class);

	private int objectId = -1;
	private byte[] macAddress;

	public CM_AION86_KEEPALIVE(int opcode, State state) {
		super(opcode, state);
	}

	@Override
	protected void readImpl() {
		int length = getRemainingBytes();
		if (length != 10) {
			if (length > 0) {
				readB(length);
			}
			return;
		}
		objectId = readD();
		macAddress = readB(6);
	}

	@Override
	protected void runImpl() {
		Player player = getConnection().getActivePlayer();
		if (player == null || objectId != player.getObjectId() || macAddress == null) {
			log.warn("[AION86-KEEPALIVE] Ignoring heartbeat with objectId={} playerPresent={} bodyLength={}",
				objectId, player != null, getRemainingBytes());
			return;
		}

		StringBuilder reportedMac = new StringBuilder(17);
		for (int i = 0; i < macAddress.length; i++) {
			if (i > 0) {
				reportedMac.append('-');
			}
			reportedMac.append(String.format("%02X", macAddress[i] & 0xFF));
		}
		String expectedMac = getConnection().getMacAddress();
		if (expectedMac != null && !expectedMac.equalsIgnoreCase(reportedMac.toString())) {
			log.warn("[AION86-KEEPALIVE] Ignoring heartbeat MAC mismatch for objectId={}", objectId);
			return;
		}

		getConnection().setLastPingTimeMS(System.currentTimeMillis());
		if (log.isDebugEnabled()) {
			log.debug("[AION86-KEEPALIVE] Refreshed connection timer for {} ({})", player.getName(), objectId);
		}
	}
}
