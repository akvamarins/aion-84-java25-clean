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
 * @author cura
 */
public class EncryptionKeyPair {

	private static final Logger log = LoggerFactory.getLogger(EncryptionKeyPair.class);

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
	private static final int SERVER_FRAME_AND_PACKET_HEADER_SIZE = 7;
	/**
	 * Static xor key
	 */
	private final static byte[] staticKey = "nKO/WctQ0AVLbpzfBkS6NevDYT8ourG5CRlmdjyJ72aswx4EPq1UgZhFMXH?3iI9".getBytes();
	/**
	 * Second byte of client packet must be equal to this
	 */
	private final static byte staticClientPacketCode = 0x75;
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
	public EncryptionKeyPair(int baseKey) {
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
	 * Check if packet was correctly decoded, also check if packet was correctly coded by aion client
	 */
	private final boolean validateClientPacket(ByteBuffer buf) {
		if (buf.remaining() < CLIENT_PACKET_HEADER_SIZE || buf.get(2) != staticClientPacketCode) {
			return false;
		}

		int opcode = buf.getShort(0) & 0xffff;
		int checksum = buf.getShort(3) & 0xffff;
		return ((opcode + buf.remaining()) & 0xffff) == ((~checksum) & 0xffff);
	}

	/**
	 * Recover the low two client-key bytes for the observed 8.4 handshake variants.
	 * The checksum determines the opcode; only known connection-stage opcodes are accepted.
	 */
	private boolean recoverHandshakeKey(ByteBuffer buf, byte[] data, int arrayIndex, byte[] clientPacketKey) {
		final int size = buf.remaining();
		if (size < CLIENT_PACKET_HEADER_SIZE || buf.get(2) != staticClientPacketCode) {
			return false;
		}

		int checksum = buf.getShort(3) & 0xffff;
		int opcode = (((~checksum) & 0xffff) - size) & 0xffff;
		if (opcode != 0x00C0 && opcode != 0x00DB && opcode != 0x00CE && opcode != 0x0158 && opcode != 0x0180) {
			return false;
		}

		int delta0 = (data[arrayIndex] & 0xff) ^ (opcode & 0xff);
		int delta1 = (data[arrayIndex + 1] & 0xff) ^ ((opcode >> 8) & 0xff);
		for (int i = 0; i < size; i++) {
			if ((i & 7) == 0) {
				data[arrayIndex + i] ^= (byte) delta0;
			}
			else if ((i & 7) == 1) {
				data[arrayIndex + i] ^= (byte) delta1;
			}
		}
		clientPacketKey[0] ^= (byte) delta0;
		clientPacketKey[1] ^= (byte) delta1;
		if (validateClientPacket(buf)) {
			log.info("Recovered 8.4 client key bytes for opcode 0x{} (byte deltas {}, {})",
					Integer.toHexString(opcode), delta0, delta1);
			return true;
		}

		// Undo unsuccessful recovery so the caller retains the original failed decrypt state.
		for (int i = 0; i < size; i++) {
			if ((i & 7) == 0) {
				data[arrayIndex + i] ^= (byte) delta0;
			}
			else if ((i & 7) == 1) {
				data[arrayIndex + i] ^= (byte) delta1;
			}
		}
		clientPacketKey[0] ^= (byte) delta0;
		clientPacketKey[1] ^= (byte) delta1;
		return false;
	}

	/**
	 * Decrypt client packet from this ByteBuffer If decryption is successful, update client key
	 *
	 * @return true if decryption was successful
	 */
	public boolean decrypt(ByteBuffer buf) {
		final byte[] data = buf.array();
		final int size = buf.remaining();
		byte[] clientPacketKey = keys[CLIENT];

		/**
		 * index to byte that should be decrypted now
		 */
		final int packetIndex = buf.arrayOffset() + buf.position();
		int arrayIndex = packetIndex;

		/**
		 * prev encrypted byte
		 */
		int prev = data[arrayIndex];

		/**
		 * decrypt first byte
		 */
		data[arrayIndex++] ^= (clientPacketKey[0] & 0xff);

		/**
		 * decrypt loop
		 */
		for (int i = 1; i < size; i++, arrayIndex++) {
			int curr = data[arrayIndex] & 0xff;
			data[arrayIndex] ^= (staticKey[i & 63] & 0xff) ^ (clientPacketKey[i & 7] & 0xff) ^ prev;
			prev = curr;
		}

		boolean recovered = false;
		if (!validateClientPacket(buf)) {
			recovered = recoverHandshakeKey(buf, data, packetIndex, clientPacketKey);
		}
		if (validateClientPacket(buf)) {
			long oldKey = (((long) clientPacketKey[0] & 0xff) << 0) | (((long) clientPacketKey[1] & 0xff) << 8) | (((long) clientPacketKey[2] & 0xff) << 16) | (((long) clientPacketKey[3] & 0xff) << 24) | (((long) clientPacketKey[4] & 0xff) << 32) | (((long) clientPacketKey[5] & 0xff) << 40) | (((long) clientPacketKey[6] & 0xff) << 48) | (((long) clientPacketKey[7] & 0xff) << 56);

			int clientOpcode = buf.getShort(0) & 0xffff;
			int keyAdvance = size - CLIENT_PACKET_HEADER_SIZE;
			// Captures show two 8.4 variants: normal C0 advances +67; recovered
			// alternate initial key advances +65 before the next client packet.
			if (clientOpcode == 0x00C0 && size == 22) {
				keyAdvance = recovered ? 65 : 67;
			}
			oldKey += keyAdvance;

			/**
			 * set key new value
			 */
			clientPacketKey[0] = (byte) (oldKey >> 0 & 0xff);
			clientPacketKey[1] = (byte) (oldKey >> 8 & 0xff);
			clientPacketKey[2] = (byte) (oldKey >> 16 & 0xff);
			clientPacketKey[3] = (byte) (oldKey >> 24 & 0xff);
			clientPacketKey[4] = (byte) (oldKey >> 32 & 0xff);
			clientPacketKey[5] = (byte) (oldKey >> 40 & 0xff);
			clientPacketKey[6] = (byte) (oldKey >> 48 & 0xff);
			clientPacketKey[7] = (byte) (oldKey >> 56 & 0xff);
			return true;
		}
		return false;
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

		/**
		 * encrypt first byte
		 */
		data[arrayIndex] ^= (serverPacketKey[0] & 0xff);

		/**
		 * prev encrypted byte
		 */
		int prev = data[arrayIndex++];

		/**
		 * encrypt loop
		 */
		for (int i = 1; i < size; i++, arrayIndex++) {
			data[arrayIndex] ^= (staticKey[i & 63] & 0xff) ^ (serverPacketKey[i & 7] & 0xff) ^ prev;
			prev = data[arrayIndex];
		}

		/**
		 * oldKey value as long
		 */
		long oldKey = (((long) serverPacketKey[0] & 0xff) << 0) | (((long) serverPacketKey[1] & 0xff) << 8) | (((long) serverPacketKey[2] & 0xff) << 16) | (((long) serverPacketKey[3] & 0xff) << 24) | (((long) serverPacketKey[4] & 0xff) << 32) | (((long) serverPacketKey[5] & 0xff) << 40) | (((long) serverPacketKey[6] & 0xff) << 48) | (((long) serverPacketKey[7] & 0xff) << 56);

		/**
		 * change key
		 */
		oldKey += size - SERVER_FRAME_AND_PACKET_HEADER_SIZE;

		/**
		 * set key new value
		 */
		serverPacketKey[0] = (byte) (oldKey >> 0 & 0xff);
		serverPacketKey[1] = (byte) (oldKey >> 8 & 0xff);
		serverPacketKey[2] = (byte) (oldKey >> 16 & 0xff);
		serverPacketKey[3] = (byte) (oldKey >> 24 & 0xff);
		serverPacketKey[4] = (byte) (oldKey >> 32 & 0xff);
		serverPacketKey[5] = (byte) (oldKey >> 40 & 0xff);
		serverPacketKey[6] = (byte) (oldKey >> 48 & 0xff);
		serverPacketKey[7] = (byte) (oldKey >> 56 & 0xff);
	}
}
