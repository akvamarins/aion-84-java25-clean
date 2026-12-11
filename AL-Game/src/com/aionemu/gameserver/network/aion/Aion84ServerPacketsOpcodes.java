/*
 * This file is part of Aion-Lightning.
 */
package com.aionemu.gameserver.network.aion;

import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.network.aion.serverpackets.*;

/**
 * Server packet IDs captured on the current Gameforge client session, plus
 * core world packet IDs taken from the local 8.4 reference table. The latter
 * are candidates for the 8.6 client and must be validated against its reply
 * and rendering behavior. There is deliberately no fallback to the legacy
 * 7.5 opcode table.
 */
public final class Aion84ServerPacketsOpcodes {

	private static final Logger log = LoggerFactory.getLogger(Aion84ServerPacketsOpcodes.class);
	private static final Map<Class<? extends AionServerPacket>, Integer> OPCODES = new HashMap<>();
	private static final Set<Class<? extends AionServerPacket>> REPORTED_UNMAPPED = ConcurrentHashMap.newKeySet();

	static {
		// Initial transport and authentication sequence observed on the 8.6 client.
		register(SM_VERSION_CHECK.class, 0x0000);
		register(SM_KEY.class, 0x0048);
		register(SM_L2AUTH_LOGIN_CHECK.class, 0x00C7);
		register(SM_ACCOUNT_ACCESS_PROPERTIES.class, 0x00F0);
		register(SM_UNK_14F.class, 0x014F);
		register(SM_CHARACTER_LIST.class, 0x00C8);
		register(SM_MAC_ADDRESS.class, 0x0168);
		register(SM_TIME_CHECK.class, 0x0027);
		register(SM_AFTER_TIME_CHECK.class, 0x0126);
		register(SM_SERVER_SETTING.class, 0x016A);
		// Candidate pong reply: the installed 8.6 x64 client has an inbound
		// handler at 0x008E that reads a 16-bit body; SM_PONG writes two zero bytes.
		register(SM_PONG.class, 0x008E);

		// With status zero the 8.6 client invokes its enter_world action after Start.
		register(SM_MAY_LOGIN_INTO_GAME.class, 0x0089);
		register(SM_ENTER_WORLD_CHECK.class, 0x000D);

		// Core world bootstrap IDs from the 8.4 reference table. These are
		// candidates for 8.6; keep the scope to packets required to initialize
		// the player and validate them from the next client session.
		register(SM_STATS_INFO.class, 0x001);
		register(SM_STATUPDATE_HP.class, 0x003);
		register(SM_STATUPDATE_MP.class, 0x004);
		register(SM_ATTACK_STATUS.class, 0x005);
		register(SM_STATUPDATE_EXP.class, 0x008);
		register(SM_NPC_INFO.class, 0x00E);
		register(SM_PLAYER_SPAWN.class, 0x00F);
		// Confirmed in the installed 8426 x64 client's inbound dispatch table:
		// 0x29 consumes the 22-byte target stats structure; 0x51 consumes two object IDs.
		register(SM_TARGET_SELECTED.class, 0x029);
		register(SM_TARGET_UPDATE.class, 0x051);
		register(SM_PLAYER_MOVE.class, 0x015);
		// Verified against the installed Game.dll: these handlers parse the
		// location packet body and the teleporter map/list body respectively.
		register(SM_TELEPORT_LOC.class, 0x014);
		register(SM_TELEPORT_MAP.class, 0x0C4);
		register(SM_DELETE.class, 0x016);
		register(SM_MESSAGE.class, 0x018);
		register(SM_SYSTEM_MESSAGE.class, 0x019);
		register(SM_INVENTORY_INFO.class, 0x01A);
		register(SM_INVENTORY_ADD_ITEM.class, 0x01B);
		// Required UI replies for NPC dialogs and item stack updates. These IDs
		// match the repository's 8.4 reference table; confirm against the live
		// client after the next interaction capture.
		register(SM_DELETE_ITEM.class, 0x01C);
		register(SM_INVENTORY_UPDATE_ITEM.class, 0x01D);
		register(SM_DIALOG_WINDOW.class, 0x03C);
		// Client dispatch handlers exist at these opcodes; dialogs now reach the
		// legacy trade service, which responds with the vendor buy/sell windows.
		register(SM_SELL_ITEM.class, 0x03E);
		register(SM_TRADELIST.class, 0x0FF);
		register(SM_ITEM_USAGE_ANIMATION.class, 0x0B7);
		register(SM_PLAYER_INFO.class, 0x020);
		register(SM_UPDATE_PLAYER_APPEARANCE.class, 0x024);
		register(SM_GAME_TIME.class, 0x026);
		register(SM_SKILL_LIST.class, 0x02C);
		register(SM_MOVE.class, 0x037);
		register(SM_PLAYER_STATE.class, 0x044);
		// The installed 8.6 client has a dedicated inbound parser at 0x25;
		// this packet drives creature emotes, including the NPC death pose.
		register(SM_EMOTION.class, 0x025);
		register(SM_QUEST_LIST.class, 0x047);
		register(SM_QUEST_COMPLETED_LIST.class, 0x07B);
		// The 8.6 client consumes the quest state update here and refreshes the completed marker.
		register(SM_QUEST_ACTION.class, 0x07C);
		register(SM_NEARBY_QUESTS.class, 0x07F);
		// The installed client parses loot status as target ID + state + DWORD,
		// and the loot list as target ID + count + 16-byte item records.
		register(SM_LOOT_STATUS.class, 0x0CD);
		register(SM_LOOT_ITEMLIST.class, 0x0CE);
		register(SM_CUBE_UPDATE.class, 0x082);
		register(SM_CHANNEL_INFO.class, 0x0E6);
		register(SM_BIND_POINT_INFO.class, 0x0EC);
		// The installed 8.6 client has a settings parser at 0x1E with the same
		// type/0x1C00-length/body envelope used by this serializer.
		register(SM_UI_SETTINGS.class, 0x01E);
		// The installed client dispatch table contains matching handlers for the
		// cast animation/result packet layouts used by these serializers.
		register(SM_CASTSPELL.class, 0x021);
		register(SM_CASTSPELL_RESULT.class, 0x02B);
		register(SM_ATTACK.class, 0x036);

		// Character creation has already completed successfully on this client.
		register(SM_CREATE_CHARACTER.class, 0x00C9);
	}

	private Aion84ServerPacketsOpcodes() {
	}

	public static int getOpcode(Class<? extends AionServerPacket> packetClass) {
		Integer opcode = OPCODES.get(packetClass);
		if (opcode == null) {
			if (REPORTED_UNMAPPED.add(packetClass)) {
				log.warn("No verified 8.6 server opcode for {}; outgoing instances will be dropped", packetClass.getName());
			}
			return -1;
		}
		return opcode;
	}

	private static void register(Class<? extends AionServerPacket> packetClass, int opcode) {
		if (OPCODES.put(packetClass, opcode) != null) {
			throw new IllegalStateException("Duplicate 8.6 server packet mapping: " + packetClass.getName());
		}
	}
}
