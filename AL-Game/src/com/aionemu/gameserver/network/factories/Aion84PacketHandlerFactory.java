/*
 * This file is part of Aion-Lightning.
 *
 * This server profile targets the captured Gameforge 8.4/8.6 client protocol.
 * Only packet IDs observed in the current client or already verified during
 * login/character selection are registered here. Unknown packets stay visible
 * in AionPacketHandler's hex log and never fall through to 7.5 parsers.
 */
package com.aionemu.gameserver.network.factories;

import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;
import com.aionemu.gameserver.network.aion.AionPacketHandler;
import com.aionemu.gameserver.network.aion.clientpackets.*;

/** Builds the isolated client-to-server packet map for the current client. */
public final class Aion84PacketHandlerFactory {

	private final AionPacketHandler handler = new AionPacketHandler();

	private Aion84PacketHandlerFactory() {
		// Captured and validated during Gameforge client authentication/lobby.
		addPacket(new CM_VERSION_CHECK(0x0C0, State.CONNECTED));
		addPacket(new CM_TIME_CHECK(0x0DB, State.CONNECTED, State.AUTHED, State.IN_GAME));
		addPacket(new CM_L2AUTH_LOGIN_CHECK(0x13B, State.CONNECTED));
		addPacket(new CM_MAC_ADDRESS(0x13A, State.AUTHED, State.IN_GAME));
		addPacket(new CM_CHARACTER_LIST(0x150, State.AUTHED));
		addPacket(new CM_CHECK_NICKNAME(0x204, State.AUTHED));
		addPacket(new CM_CREATE_CHARACTER(0x0B3, State.AUTHED));
		// Start sends an empty request. A successful reply lets the client send its selected character ID.
		addPacket(new CM_MAY_LOGIN_INTO_GAME(0x188, State.AUTHED));
		addPacket(new CM_PING(0x188, State.IN_GAME));
		// After Start is accepted, the client sends the selected character's 32-bit object ID.
		addPacket(new CM_ENTER_WORLD(0x0D5, State.AUTHED));
		// This packet arrives automatically after the character list and recurs in-game.
		addPacket(new CM_AION84_ENTER_WORLD_PROBE(0x2EB, State.AUTHED, State.IN_GAME));
		addPacket(new CM_AION86_LEVEL_READY(0x15C, State.IN_GAME)); // Observed empty packet immediately after map load; inferred map-ready transition
		// 0x0162 is state-dependent in this client profile: it carries the
		// character-entry request while the connection is AUTHED, then becomes
		// the captured keepalive (active objectId + six-byte client MAC) in-game.
		addPacket(new CM_ENTER_WORLD(0x162, State.AUTHED));
		addPacket(new CM_AION86_KEEPALIVE(0x162, State.IN_GAME));
		addPacket(new CM_AION86_ADMIN_COMMAND(0x0CF, State.IN_GAME)); // Captured //speed 100 as NUL-terminated UTF-16BE
		addPacket(new CM_MOVE(0x0E7, State.IN_GAME)); // Captured 26-byte coordinate/vector movement packet
		addPacket(new CM_MOVE(0x0F3, State.IN_GAME)); // Captured 14-byte position/stop movement packet
		addPacket(new CM_TARGET_SELECT(0x0D7, State.IN_GAME)); // Captured body is objectId(D)+selectionType(C); IDs match SM_NPC_INFO
		addPacket(new CM_SHOW_DIALOG(0x02F1, State.IN_GAME)); // Observed after selecting/interacting with NPCs; body is target objectId(D)
		addPacket(new CM_DIALOG_SELECT(0x02E1, State.IN_GAME)); // Captured 18-byte target/dialog/reward/page/quest selection body
		addPacket(new CM_TELEPORT_SELECT(0x014C, State.IN_GAME)); // Captured teleporter object ID, destination ID and trailing short
		addPacket(new CM_CASTSPELL(0x0E4, State.IN_GAME)); // Captured 14-byte body matches skillId/level/targetType/target/hitTime/unk
		addPacket(new CM_USE_ITEM(0x0E1, State.IN_GAME)); // Captured twice on scroll use: item objectId(D)+use type(C); not legacy 7.5 target-select here
		addPacket(new CM_EQUIP_ITEM(0x00D6, State.IN_GAME)); // Captured action(C), slot(Q), item ID(D) when equipping Old Paint Rings
		addPacket(new CM_MOVE_ITEM(0x0156, State.IN_GAME)); // Captured item ID, source, destination and cube slot after item additions
		addPacket(new CM_AION84_QUICKBAR_CONFIG(0x0FFD1, State.IN_GAME)); // Captured compressed UTF-16 quickbar XML
		addPacket(new CM_AION84_QUICKBAR_CONFIG(0x0FFCF, State.IN_GAME)); // Earlier captured quickbar_option_ex XML on this client
		addPacket(new CM_AION84_QUICKBAR_ACTION(0x02F7, State.IN_GAME)); // Captured one-byte action; slot 1 matches quickbar skill 2864
		addPacket(new CM_PLAY_MOVIE_END(0x0113, State.IN_GAME)); // Captured 15-byte movie-end body: type, target, dialog, movie, unknown
		addPacket(new CM_CLOSE_DIALOG(0x02F2, State.IN_GAME)); // Captured four-byte dialog target when closing 8.6 book dialogs
		addPacket(new CM_AION84_START_LOOT(0x02F9, State.IN_GAME)); // Captured empty corpse-loot open request; current target identifies the corpse
		addPacket(new CM_START_LOOT(0x0163, State.IN_GAME)); // Captured corpse objectId(D) + action(C) loot request
		addPacket(new CM_AION84_CLOSE_LOOT(0x01BC, State.IN_GAME)); // Captured one-byte loot-window close request
		addPacket(new CM_ATTACK(0x00E9, State.IN_GAME)); // Captured target(D), attack counter(C), time(H), type(C)
		addPacket(new CM_AION84_LOOT_ITEM_DWORD(0x0155, State.IN_GAME)); // Captured Take All item requests: target object ID(D) + loot index(D)
		addPacket(new CM_ENTER_WORLD(0x0B7, State.AUTHED)); // Versioned 8.4 map: objectId (4 bytes)
	}

	public static Aion84PacketHandlerFactory getInstance() {
		return SingletonHolder.INSTANCE;
	}

	public AionPacketHandler getPacketHandler() {
		return handler;
	}

	private void addPacket(AionClientPacket packet) {
		handler.addPacketPrototype(packet);
	}

	private static final class SingletonHolder {
		private static final Aion84PacketHandlerFactory INSTANCE = new Aion84PacketHandlerFactory();
	}
}
