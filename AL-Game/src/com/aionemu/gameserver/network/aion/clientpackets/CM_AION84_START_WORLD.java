/*
 * 8.6 lobby Start request. Opcode 0x02EB is registered only while AUTHED;
 * it has separate periodic behavior while the player is already in-game.
 *
 * A Start click with the first character selected was captured as body 00 00.
 * The first byte is used as a zero-based character-list slot; nonzero slot
 * values still need live confirmation.
 */
package com.aionemu.gameserver.network.aion.clientpackets;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.model.account.PlayerAccountData;
import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection;
import com.aionemu.gameserver.network.aion.AionConnection.State;
import com.aionemu.gameserver.services.player.PlayerEnterWorldService;

public class CM_AION84_START_WORLD extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_AION84_START_WORLD.class);
	private int payloadLength;
	private int characterSlot = -1;
	private int unverifiedField = -1;

	public CM_AION84_START_WORLD(int opcode, State state) {
		super(opcode, state);
	}

	@Override
	protected void readImpl() {
		payloadLength = getRemainingBytes();
		if (payloadLength == 2) {
			characterSlot = readC() & 0xFF;
			unverifiedField = readC() & 0xFF;
		}
		else if (payloadLength > 0) {
			readB(payloadLength);
		}
	}

	@Override
	protected void runImpl() {
		AionConnection client = getConnection();
		if (payloadLength != 2 || characterSlot < 0) {
			log.warn("[AION86-WORLD] Ignoring Start request with unverified body length={} bytes", payloadLength);
			return;
		}

		List<PlayerAccountData> characters = client.getAccount().getSortedAccountsList();
		if (characterSlot >= characters.size()) {
			log.warn("[AION86-WORLD] Start requested character slot {} but account has {} characters",
				characterSlot, characters.size());
			return;
		}

		PlayerAccountData selected = characters.get(characterSlot);
		int objectId = selected.getPlayerCommonData().getPlayerObjId();
		log.info("[AION86-WORLD] Start request slot={} auxiliary={} resolved to owned character objectId={}; invoking PlayerEnterWorldService",
			characterSlot, unverifiedField, objectId);
		PlayerEnterWorldService.startEnterWorld(objectId, client);
	}
}
