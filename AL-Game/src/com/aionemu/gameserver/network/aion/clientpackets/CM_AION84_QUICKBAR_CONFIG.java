package com.aionemu.gameserver.network.aion.clientpackets;

import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.network.aion.Aion84QuickbarState;
import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;

/** Parses the compressed quickbar XML captured in client opcode 0xFFD1. */
public class CM_AION84_QUICKBAR_CONFIG extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_AION84_QUICKBAR_CONFIG.class);
	private static final Pattern QB_ENTRY = Pattern.compile("<qb>\\s*(\\d+)\\s+(\\d+)\\s+(\\d+)\\s*</qb>");
	private byte[] payload;

	public CM_AION84_QUICKBAR_CONFIG(int opcode, State state, State... restStates) {
		super(opcode, state, restStates);
	}

	@Override
	protected void readImpl() {
		payload = readB(getRemainingBytes());
	}

	@Override
	protected void runImpl() {
		String xml = inflateUtf16Xml(payload);
		Map<Integer, Aion84QuickbarState.Action> actions = decode(xml);
		if (actions.isEmpty()) {
			log.warn("Could not decode 8.6 quickbar configuration ({} bytes)", payload.length);
			return;
		}
		Player player = getConnection().getActivePlayer();
		Aion84QuickbarState.replace(player, actions);
		byte[] shortcuts = xml.getBytes(StandardCharsets.UTF_16LE);
		if (player.getPlayerSettings() != null && shortcuts.length <= 0x1C00) {
			player.getPlayerSettings().setShortcuts(shortcuts);
			log.info("Stored {} bytes of 8.6 quickbar settings for player {}", shortcuts.length, player.getName());
		}
		else if (shortcuts.length > 0x1C00) {
			log.warn("8.6 quickbar settings for player {} are too large to replay: {} bytes", player.getName(), shortcuts.length);
		}
		Aion84QuickbarState.Action slotFive = actions.get(5);
		if (slotFive == null) {
			log.info("Loaded {} quickbar entries for player {}; slot 5 is empty", actions.size(), player.getName());
		}
		else {
			log.info("Loaded {} quickbar entries for player {}; slot 5 type={} id={}",
				actions.size(), player.getName(), slotFive.getType(), slotFive.getId());
		}
	}

	private static Map<Integer, Aion84QuickbarState.Action> decode(String xml) {
		Map<Integer, Aion84QuickbarState.Action> actions = new HashMap<>();
		if (xml == null || !xml.contains("<quickbar_option_ex>")) {
			return actions;
		}
		Matcher matcher = QB_ENTRY.matcher(xml);
		while (matcher.find()) {
			int slot = Integer.parseInt(matcher.group(1));
			int type = Integer.parseInt(matcher.group(2));
			int id = Integer.parseInt(matcher.group(3));
			if (slot >= 0 && slot <= 255) {
				actions.put(slot, new Aion84QuickbarState.Action(type, id));
			}
		}
		return actions;
	}

	private static String inflateUtf16Xml(byte[] payload) {
		for (int offset = 0; offset + 2 < payload.length; offset++) {
			int cmf = payload[offset] & 0xFF;
			int flg = payload[offset + 1] & 0xFF;
			if (cmf != 0x78 || ((cmf << 8) | flg) % 31 != 0) {
				continue;
			}
			Inflater inflater = new Inflater();
			try {
				inflater.setInput(payload, offset, payload.length - offset);
				ByteArrayOutputStream out = new ByteArrayOutputStream(1024);
				byte[] buffer = new byte[1024];
				while (!inflater.finished() && out.size() < 65536) {
					int count = inflater.inflate(buffer);
					if (count > 0) {
						out.write(buffer, 0, count);
					}
					else if (inflater.needsInput() || inflater.needsDictionary()) {
						break;
					}
				}
				if (inflater.finished()) {
					return out.toString(StandardCharsets.UTF_16LE);
				}
			}
			catch (DataFormatException e) {
				// This byte sequence was not the start of the compressed XML.
			}
			finally {
				inflater.end();
			}
		}
		return null;
	}
}
