/**
 * This file is part of Aion-Lightning <aion-lightning.org>.
 *
 *  Aion-Lightning is free software: you can redistribute it and/or modify
 *  it under the terms of the GNU General Public License as published by
 *  the Free Software Foundation, either version 3 of the License, or
 *  (at your option) any later version.
 *
 *  Aion-Lightning is distributed in the hope that it will be useful,
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *  GNU General Public License for more details. *
 *  You should have received a copy of the GNU General Public License
 *  along with Aion-Lightning.
 *  If not, see <http://www.gnu.org/licenses/>.
 */
package com.aionemu.gameserver.network.aion.clientpackets;

import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;
import com.aionemu.gameserver.network.aion.serverpackets.SM_AFTER_TIME_CHECK;
import com.aionemu.gameserver.network.aion.serverpackets.SM_SERVER_SETTING;
import com.aionemu.gameserver.network.aion.serverpackets.SM_VERSION_CHECK;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * @author -Nemesiss-
 */
public class CM_VERSION_CHECK extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_VERSION_CHECK.class);

	/**
	 * Aion Client version
	 */
	private int version;
	@SuppressWarnings("unused")
	private int subversion;
	@SuppressWarnings("unused")
	private int windowsEncoding;
	@SuppressWarnings("unused")
	private int windowsVersion;
	@SuppressWarnings("unused")
	private int windowsSubVersion;

	/**
	 * Constructs new instance of <tt>CM_VERSION_CHECK </tt> packet
	 *
	 * @param opcode
	 */
	public CM_VERSION_CHECK(int opcode, State state, State... restStates) {
		super(opcode, state, restStates);
	}

	/**
	 * {@inheritDoc}
	 */
	@Override
	protected void readImpl() {
		version = readH();
		subversion = readH();
		windowsEncoding = readD();
		windowsVersion = readD();
		windowsSubVersion = readD();
		readC();// always 2?
	}

	/**
	 * {@inheritDoc}
	 */
	@Override
	protected void runImpl() {
		log.info("[HANDSHAKE-PCAP] CM_VERSION_CHECK version={} subversion={} windowsEncoding={} windowsVersion={} windowsSubVersion={}",
			version, subversion, windowsEncoding, windowsVersion, windowsSubVersion);
		sendPacket(new SM_VERSION_CHECK(version));
		if (Boolean.getBoolean("aion84.handshake.versionOnly")) {
			log.info("[HANDSHAKE-PCAP] Diagnostic mode: sent only SM_VERSION_CHECK");
			return;
		}
		sendPacket(new SM_AFTER_TIME_CHECK());
		if (Boolean.getBoolean("aion84.handshake.versionTimeOnly")) {
			log.info("[HANDSHAKE-PCAP] Diagnostic mode: sent SM_VERSION_CHECK and SM_AFTER_TIME_CHECK only");
			return;
		}
		sendPacket(new SM_SERVER_SETTING());
	}
}
