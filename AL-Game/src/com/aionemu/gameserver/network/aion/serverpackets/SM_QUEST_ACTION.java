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
package com.aionemu.gameserver.network.aion.serverpackets;

import com.aionemu.gameserver.dataholders.DataManager;
import com.aionemu.gameserver.model.templates.QuestTemplate;
import com.aionemu.gameserver.model.templates.quest.QuestExtraCategory;
import com.aionemu.gameserver.network.aion.AionConnection;
import com.aionemu.gameserver.network.aion.AionServerPacket;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

/**
 * @author VladimirZ
 */
public class SM_QUEST_ACTION extends AionServerPacket {

	protected int questId;
	private int status;
	private int step;
	private int completeCount;
	protected int action;
	private int timer;
	private int sharerId;
	@SuppressWarnings("unused")
	private boolean unk;

	private void initializeAction(int action, int questId) {
		this.action = action;
		this.questId = questId;
		QuestTemplate questTemplate = DataManager.QUEST_DATA.getQuestById(questId);
		if (questTemplate != null && questTemplate.getExtraCategory() != QuestExtraCategory.NONE) {
			// These quests use a different UI. Skip the packet before it is queued.
			setOpcode(-1);
		}
	}

	/**
	 * Accept Quest(1)
	 *
	 * @param questId
	 * @param status
	 * @param step
	 */
	public SM_QUEST_ACTION(int questId, int status, int step) {
		initializeAction(1, questId);
		this.status = status;
		this.step = step;
	}

	/**
	 * Quest Steps/Finish (2)
	 *
	 * @param questId
	 * @param status
	 * @param step
	 */
	public SM_QUEST_ACTION(int questId, QuestStatus status, int step) {
		this(questId, status, step, 0);
	}

	public SM_QUEST_ACTION(int questId, QuestStatus status, int step, int completeCount) {
		initializeAction(2, questId);
		this.status = status.value();
		this.step = step;
		this.completeCount = completeCount;
	}

	/**
	 * Delete Quest(3)
	 *
	 * @param questId
	 */
	public SM_QUEST_ACTION(int questId) {
		initializeAction(3, questId);
	}

	/**
	 * Display Timer(4)
	 *
	 * @param questId
	 * @param timer
	 */
	public SM_QUEST_ACTION(int questId, int timer) {
		initializeAction(4, questId);
		this.timer = timer;
		this.step = 0;
	}

	public SM_QUEST_ACTION(int questId, int sharerId, boolean unk) {
		initializeAction(5, questId);
		this.sharerId = sharerId;
		this.unk = unk;
	}

	/**
	 * Display Timer(4)
	 *
	 * @param questId
	 * @param fake
	 * @param timer
	 */
	public SM_QUEST_ACTION(int questId, boolean fake) {
		initializeAction(6, questId);
		this.timer = 0;
		this.step = 0;
	}

	/*
	 * (non-Javadoc)
	 * @see com.aionemu.commons.network.mmocore.SendablePacket#writeImpl(com.aionemu.commons.network.mmocore.MMOConnection)
	 */
	@Override
	protected void writeImpl(AionConnection con) {
		writeC(action);
		writeD(questId);
		switch (action) {
			case 1:
				writeC(status);// quest status goes by ENUM value
				writeC(0x0);
				writeD(step);// current quest step
				writeH(0);
				writeC(0);
				break;
			case 2:
				writeC(status);// quest status goes by ENUM value
				writeC(0x0);
				writeD(step);// current quest step
				writeC(completeCount);
				writeC(0);
				break;
			case 3:
				writeD(0);
				break;
			case 4:
				writeD(timer);// sets client timer ie 84030000 is 900 seconds/15 mins
				writeC(0x01);
				writeH(0x0);
				writeC(0x01);
				break;
			case 5:
				writeD(this.sharerId);
				writeD(0);
				break;
			case 6:
				writeH(0x01);// ???
				writeH(0x0);
				break;
		}
	}
}
