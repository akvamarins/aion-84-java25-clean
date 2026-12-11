/*
 * Passive probe for Gameforge client opcode 0x02EB.
 * Its meaning is unverified. A two-byte 00 00 body appears immediately after
 * the character list and repeats every 180 seconds in-game, so it must never
 * be treated as a character-slot or world-entry request without new evidence.
 */
package com.aionemu.gameserver.network.aion.clientpackets;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;

public class CM_AION84_ENTER_WORLD_PROBE extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_AION84_ENTER_WORLD_PROBE.class);
	private int payloadLength;
	private int field0 = -1;
	private int field1 = -1;

	public CM_AION84_ENTER_WORLD_PROBE(int opcode, State state, State... restStates) {
		super(opcode, state, restStates);
	}

	@Override
	protected void readImpl() {
		payloadLength = getRemainingBytes();
		if (payloadLength == 2) {
			field0 = readC() & 0xFF;
			field1 = readC() & 0xFF;
		}
		else if (payloadLength > 0) {
			readB(payloadLength);
		}
	}

	@Override
	protected void runImpl() {
		String bodyFields = field0 < 0 ? "unparsed" : String.format("%02X %02X", field0, field1);
		log.info("[AION84-PROBE] CM 0x02EB body length={} bytes, fields={}", payloadLength, bodyFields);
		log.info("[AION84-PROBE] passive only; no character selection or world entry performed");
	}
}
