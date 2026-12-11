/*
 * Aion 8.6 admin chat command captured on the GameServer connection.
 * The payload is a NUL-terminated UTF-16BE string (for example "//speed 100").
 */
package com.aionemu.gameserver.network.aion.clientpackets;

import java.nio.charset.StandardCharsets;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;
import com.aionemu.gameserver.utils.chathandlers.ChatProcessor;

/** Decodes the 8.6 command packet and delegates authorization to ChatProcessor. */
public final class CM_AION86_ADMIN_COMMAND extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_AION86_ADMIN_COMMAND.class);
	private static final int MAX_COMMAND_BYTES = 2048;
	private String command;

	public CM_AION86_ADMIN_COMMAND(int opcode, State state) {
		super(opcode, state);
	}

	@Override
	protected void readImpl() {
		int length = getRemainingBytes();
		if (length == 0 || length > MAX_COMMAND_BYTES) {
			readB(length);
			return;
		}

		byte[] bytes = readB(length);
		int stringLength = length;
		if ((stringLength & 1) != 0) {
			// The captured client appends one zero alignment byte after UTF-16BE NUL.
			if (bytes[stringLength - 1] != 0) {
				return;
			}
			stringLength--;
		}

		command = new String(bytes, 0, stringLength, StandardCharsets.UTF_16BE);
		int terminator = command.indexOf('\0');
		if (terminator < 0 || !command.substring(terminator).chars().allMatch(ch -> ch == 0)) {
			command = null;
			return;
		}
		// The captured client includes a two-byte string terminator.
		command = command.substring(0, terminator);
	}

	@Override
	protected void runImpl() {
		Player player = getConnection().getActivePlayer();
		if (player == null || command == null || !command.startsWith("//")) {
			log.debug("Ignoring malformed/non-admin Aion 8.6 command packet from active player");
			return;
		}

		// ChatProcessor and AdminCommand enforce command registration and access levels.
		boolean handled = ChatProcessor.getInstance().handleChatCommand(player, command);
		if (!handled) {
			log.info("Unrecognized or unauthorized Aion 8.6 admin command from player {}", player.getName());
		}
	}
}
