/*
 * This file is part of Aion-Lightning <aion-lightning.org>.
 *
 * Aion-Lightning is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 */
package com.aionemu.gameserver.network;

import java.nio.charset.StandardCharsets;

/**
 * Protocol constants extracted from the installed Gameforge client build.
 * Keep these separate from the legacy 7.5 {@link Crypt} profile.
 */
public final class Aion84ProtocolProfile {

	public static final String CLIENT_FILE_VERSION = "8426.0903.1029.24009";
	public static final String CLIENT_GAME_DLL_SHA256 = "224926c71b960fdf0ef5f11a116a9d2dabb1832f024c149d90715ef5671f6585";

	public static final int FALSE_KEY_XOR = 0xCD92E4D9;
	public static final int FALSE_KEY_ADD = 0x3FF2CCDF;
	public static final int KEY_HIGH_DWORD = 0x87546CA1;
	public static final int PACKET_KEY_STEP = 1; // one key increment per encrypted body byte

	// Client-to-server marker/header values are confirmed by exact offline
	// decoding of saved x64 sessions; server-to-client values are also in the
	// x64 decoder at VA 0x180826650.
	public static final byte CLIENT_PACKET_MARKER = 0x75;
	public static final byte SERVER_PACKET_MARKER = 0x56;

	static final byte[] STATIC_XOR_KEY =
		"nKO/WctQ0AVLbpzfBkS6NevDYT8ourG5CRlmdjyJ72aswx4EPq1UgZhFMXH?3iI9".getBytes(StandardCharsets.US_ASCII);

	private Aion84ProtocolProfile() {
	}

	/**
	 * Encode the server's 32-bit base key for the 8.4 SM_KEY packet.
	 * The inverse operations and constants are present in this client's SM_KEY reader.
	 */
	public static int encodeFalseKey(int key) {
		return (key ^ FALSE_KEY_XOR) + FALSE_KEY_ADD;
	}

	/**
	 * Recover the low 32 bits of the session key from the SM_KEY value.
	 */
	public static int decodeFalseKey(int falseKey) {
		return (falseKey - FALSE_KEY_ADD) ^ FALSE_KEY_XOR;
	}

	/** Encode an outgoing server opcode as the x64 client expects it on the wire. */
	public static int encodeServerOpcode(int opcode) {
		return ((opcode + 0xD8) ^ 0xD9) & 0xFFFF;
	}

	/** Decode the server opcode in the x64 client's packet reader. */
	public static int decodeServerOpcode(int encodedOpcode) {
		return ((encodedOpcode ^ 0xD9) - 0xD8) & 0xFFFF;
	}

	/** The server packet's 16-bit trailer is the complement of its wire opcode. */
	public static int serverPacketChecksum(int encodedOpcode) {
		return (~encodedOpcode) & 0xFFFF;
	}

	/**
	 * Build the initial 64-bit key value read by this client.
	 */
	public static long initialKey(int falseKey) {
		return (Integer.toUnsignedLong(decodeFalseKey(falseKey)))
			| (Integer.toUnsignedLong(KEY_HIGH_DWORD) << 32);
	}

	/**
	 * Advance the stream key after an encrypted packet body.
	 * The x64 client adds the number of encrypted bytes to its 64-bit key state.
	 */
	public static long advancePacketKey(long key, int encryptedBodyLength) {
		if (encryptedBodyLength < 0) {
			throw new IllegalArgumentException("encryptedBodyLength must be non-negative");
		}
		return key + (long) encryptedBodyLength * PACKET_KEY_STEP;
	}
}
