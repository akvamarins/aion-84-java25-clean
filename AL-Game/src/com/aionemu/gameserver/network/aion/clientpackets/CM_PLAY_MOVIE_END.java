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

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.model.gameobjects.VisibleObject;
import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;
import com.aionemu.gameserver.questEngine.QuestEngine;
import com.aionemu.gameserver.questEngine.model.QuestEnv;

/**
 * @author MrPoke
 */
public class CM_PLAY_MOVIE_END extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_PLAY_MOVIE_END.class);

	@SuppressWarnings("unused")
	private int type;
	private int targetObjectId;
	@SuppressWarnings("unused")
	private int dialogId;
	private int movieId;
	@SuppressWarnings("unused")
	private int unk;

	public CM_PLAY_MOVIE_END(int opcode, State state, State... restStates) {
		super(opcode, state, restStates);
	}

	/**
	 * {@inheritDoc}
	 */
	@Override
	protected void readImpl() {
		type = readC();
		targetObjectId = readD();
		dialogId = readD();
		movieId = readH();
		unk = readD();
	}

	/**
	 * {@inheritDoc}
	 */
	@Override
	protected void runImpl() {
		Player player = getConnection().getActivePlayer();
		VisibleObject target = player.getKnownList().getObject(targetObjectId);
		log.info("[AION84-MOVIE] Movie end type={} targetObjectId={} dialogId={} movieId={} targetNpcId={}",
			type, targetObjectId, dialogId, movieId, target == null ? 0 : target.getObjectTemplate().getTemplateId());
		QuestEngine.getInstance().onMovieEnd(new QuestEnv(target, player, 0, 0), movieId);
        if (player.getPosition().isInstanceMap()) {
            player.getPosition().getWorldMapInstance().getInstanceHandler().onPlayMovieEnd(player, movieId);
        } 
        else {
            player.getPosition().getWorld().getWorldMap(player.getWorldId()).getWorldHandler().onPlayMovieEnd(player, movieId);
        }
	}
}
