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
package com.aionemu.gameserver.network;

import java.nio.ByteBuffer;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * 8.4 x64 client transport cipher profile. The x64 byte transform and key
 * step match the installed Game.dll; saved frames also validate the client
 * header when decrypted from their session's SM_KEY without key searching.
 */
public class Aion84EncryptionKeyPair {

	private static final Logger log = LoggerFactory.getLogger(Aion84EncryptionKeyPair.class);

	/**
	 * keys index to access SERVER encryption key
	 *
	 * @see EncryptionKeyPair.keys
	 */
	private static final int SERVER = 0;
	/**
	 * keys index to access CLIENT encryption key
	 *
	 * @see EncryptionKeyPair.keys
	 */
	private static final int CLIENT = 1;
	private static final int CLIENT_PACKET_HEADER_SIZE = 5;
	/**
	 * Static xor key
	 */
	private final static byte[] staticKey = Aion84ProtocolProfile.STATIC_XOR_KEY;
	/**
	 * Second byte of client packet must be equal to this
	 */
	private final static byte staticClientPacketCode = Aion84ProtocolProfile.CLIENT_PACKET_MARKER;
	/**
	 * Base key used to generate client/server keys
	 */
	private int baseKey = 0;
	/**
	 * Encryption keys
	 */
	private byte[][] keys = null;
	/**
	 * Date of last key use
	 */
	private long lastUpdate;

	/**
	 * Initializes client/server encryption keys based on baseKey
	 *
	 * @param baseKey
	 *            random integer
	 */
	public Aion84EncryptionKeyPair(int baseKey) {
		this.baseKey = baseKey;
		this.keys = new byte[2][];
		this.keys[SERVER] = new byte[] { (byte) (baseKey & 0xff), (byte) ((baseKey >> 8) & 0xff), (byte) ((baseKey >> 16) & 0xff), (byte) ((baseKey >> 24) & 0xff), (byte) 0xa1, (byte) 0x6c, (byte) 0x54, (byte) 0x87 };
		this.keys[CLIENT] = new byte[this.keys[SERVER].length];
		System.arraycopy(this.keys[SERVER], 0, this.keys[CLIENT], 0, this.keys[SERVER].length);
		this.lastUpdate = System.currentTimeMillis();
	}

	/**
	 * @return the baseKey used to generate the key pair
	 */
	public int getBaseKey() {
		return baseKey;
	}

	/**
	 * {@inheritDoc}
	 */
	@Override
	public String toString() {
		StringBuilder sb = new StringBuilder();
		sb.append("{client:0x");
		for (int i = 0; i < keys[CLIENT].length; i++) {
			sb.append(Integer.toHexString(keys[CLIENT][i] & 0xff));
		}
		sb.append(",server:0x");
		for (int i = 0; i < keys[SERVER].length; i++) {
			sb.append(Integer.toHexString(keys[SERVER][i] & 0xff));
		}
		sb.append(",base:0x");
		sb.append(Integer.toHexString(baseKey));
		sb.append(",update:" + lastUpdate + "}");
		return sb.toString();
	}

	/**
	 * The 8426 client stores (opcode + packet length) in the opcode field. The
	 * checksum is the complement of that encoded value. Captured first packets
	 * decode as CM_VERSION_CHECK (0xC0) and CM_TIME_CHECK (0xDB).
	 */
	private final int decodeClientOpcode(ByteBuffer buf) {
		int position = buf.position();
		int size = buf.remaining();
		if (size < CLIENT_PACKET_HEADER_SIZE || buf.get(position + 2) != staticClientPacketCode) {
			return -1;
		}

		int encodedOpcode = buf.getShort(position) & 0xffff;
		int checksum = buf.getShort(position + 3) & 0xffff;
		int opcode = (encodedOpcode - size) & 0xffff;
		if (((opcode + size) & 0xffff) != ((~checksum) & 0xffff)) {
			return -1;
		}

		// Normalize the opcode so the existing packet handler can dispatch it.
		buf.putShort(position, (short) opcode);
		return opcode;
	}

	/**
	 * Decrypt client packet from this ByteBuffer If decryption is successful, update client key
	 *
	 * @return true if decryption was successful
	 */
	public boolean decrypt(ByteBuffer buf) {
		final byte[] data = buf.array();
		final int size = buf.remaining();
		if (size == 0) {
			return false;
		}
		byte[] clientPacketKey = keys[CLIENT];

		/**
		 * index to byte that should be decrypted now
		 */
		final int packetIndex = buf.arrayOffset() + buf.position();
		byte[] encrypted = new byte[size];
		System.arraycopy(data, packetIndex, encrypted, 0, size);
		long key = readKey(clientPacketKey);
		decryptWithKey(data, packetIndex, size, key);
		// The client advances its transmit state for every encrypted body, even
		// when the receiver later rejects the decoded protocol header.
		writeKey(clientPacketKey, Aion84ProtocolProfile.advancePacketKey(key, size));
		int clientOpcode = decodeClientOpcode(buf);
		if (clientOpcode < 0) {
			System.arraycopy(encrypted, 0, data, packetIndex, size);
			return false;
		}

		// Game.dll x64 advances its client-transmit key by the encrypted body
		// length (VA 0x18085E93D); see the protocol research note.
		log.info("[AION84-PROTOCOL] decoded client opcode 0x{} ({} encrypted packet bytes)",
			String.format("%04X", clientOpcode), size);
		return true;
	}

	private static long readKey(byte[] key) {
		long value = 0;
		for (int i = 0; i < key.length; i++) {
			value |= ((long) key[i] & 0xff) << (i * 8);
		}
		return value;
	}

	private static void writeKey(byte[] target, long value) {
		for (int i = 0; i < target.length; i++) {
			target[i] = (byte) (value >>> (i * 8));
		}
	}

	private static void decryptWithKey(byte[] data, int packetIndex, int size, long key) {
		int previousCiphertext = data[packetIndex] & 0xff;
		data[packetIndex] ^= (byte) key;
		for (int i = 1; i < size; i++) {
			int arrayIndex = packetIndex + i;
			int currentCiphertext = data[arrayIndex] & 0xff;
			int keyByte = (int) (key >> ((i & 7) * 8)) & 0xff;
			data[arrayIndex] = (byte) (currentCiphertext ^ (staticKey[i & 63] & 0xff) ^ keyByte ^ previousCiphertext);
			previousCiphertext = currentCiphertext;
		}
	}

	/**
	 * Encrypt server packet from this ByteBuffer
	 */
	public void encrypt(ByteBuffer buf) {
		final byte[] data = buf.array();
		final int size = buf.remaining();
		byte[] serverPacketKey = keys[SERVER];

		/**
		 * index to byte that should be encrypted now
		 */
		int arrayIndex = buf.arrayOffset() + buf.position();

		// Save C[0] after encoding; subsequent bytes feed back the previous
		// ciphertext byte, as in the client network direction.
		data[arrayIndex] ^= (serverPacketKey[0] & 0xff);
		int previousCiphertext = data[arrayIndex] & 0xff;
		arrayIndex++;

		/**
		 * encrypt loop
		 */
		for (int i = 1; i < size; i++, arrayIndex++) {
			data[arrayIndex] ^= (staticKey[i & 63] & 0xff) ^ (serverPacketKey[i & 7] & 0xff) ^ previousCiphertext;
			previousCiphertext = data[arrayIndex] & 0xff;
		}

		/**
		 * oldKey value as long
		 */
		long oldKey = (((long) serverPacketKey[0] & 0xff) << 0) | (((long) serverPacketKey[1] & 0xff) << 8) | (((long) serverPacketKey[2] & 0xff) << 16) | (((long) serverPacketKey[3] & 0xff) << 24) | (((long) serverPacketKey[4] & 0xff) << 32) | (((long) serverPacketKey[5] & 0xff) << 40) | (((long) serverPacketKey[6] & 0xff) << 48) | (((long) serverPacketKey[7] & 0xff) << 56);

		/**
		 * change key
		 */
		// Game.dll x64 advances its server-receive key by the encrypted body length
		// (VA 0x18085E802); the two-byte outer length is excluded from this slice.
		writeKey(serverPacketKey, Aion84ProtocolProfile.advancePacketKey(oldKey, size));
	}
}
