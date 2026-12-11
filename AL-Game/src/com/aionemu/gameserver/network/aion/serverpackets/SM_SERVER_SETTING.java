/**
 * This file is part of Aion-Lightning <aion-lightning.org>.
 *
 * Aion-Lightning is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 */
package com.aionemu.gameserver.network.aion.serverpackets;

import com.aionemu.gameserver.configs.main.EventsConfig;
import com.aionemu.gameserver.configs.main.GSConfig;
import com.aionemu.gameserver.network.aion.AionConnection;
import com.aionemu.gameserver.network.aion.AionServerPacket;
import com.aionemu.gameserver.services.events.EventService;

/** 8.4 server settings packet (opcode 0x16A, 107-byte payload). */
public class SM_SERVER_SETTING extends AionServerPacket {

	@Override
	protected void writeImpl(AionConnection con) {
		writeD(1);
		writeD(0);
		writeD(0);
		writeD(1577123840);

		writeC(1);
		writeC(1);
		writeC(10);
		writeC(1);
		writeC(10);
		writeC(1);
		writeC(1);
		writeC(10);
		writeC(1);
		writeC(2);
		writeC(0);
		writeC(GSConfig.CHARACTER_REENTRY_TIME);
		writeH(EventsConfig.ENABLE_DECOR);
		writeH(EventService.getInstance().getEventType().getId());

		writeC(0);
		writeC(4);
		writeC(1);
		writeB(new byte[5]);
		writeC(1);
		writeC(1);
		writeB(new byte[3]);
		writeC(64);
		writeC(64);
		writeC(1);
		writeC(10);
		writeB(new byte[3]);
		writeC(1);
		writeB(new byte[4]);
		writeC(1);
		writeC(GSConfig.CHARACTER_LIMIT_COUNT);
		writeB(new byte[2]);
		writeC(-128);
		writeC(63);
		writeC(1);
		writeB(new byte[4]);

		writeD(190200100);
		writeC(1);
		writeC(0);
		writeC(1);
		writeC(0);
		writeC(0);
		writeC(1);
		writeC(0);
		writeD(50000);
		writeB(new byte[20]);
		writeD(0);

		// Client 8426.0903's opcode 0x16A handler reads a 150-byte fixed block,
		// followed by a uint16-length string. The only available Archsoft source
		// describes 107 bytes, so keep its known prefix and zero-fill the unknown
		// tail while validating the live client parser.
		writeB(new byte[43]);
		writeH(0);
	}
}
