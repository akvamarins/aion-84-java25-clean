package quest.poeta;

import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;
import com.aionemu.gameserver.services.QuestService;
import com.aionemu.gameserver.world.zone.ZoneName;

public class _60009HaramelsSecret extends QuestHandler {
	private static final int QUEST_ID = 60009;
	private static final int TRACK_ID = 820012;
	private static final int ROYER_ID = 820133;
	private static final int GESTANERK_ID = 799524;
	private static final int KASIS_ID = 820006;
	private static final int KAKITI_ID = 653196;
	private static final int MUMU_HAM_ID = 653205;
	private static final int HAMERUN_ID = 653218;

	public _60009HaramelsSecret() {
		super(QUEST_ID);
	}

	@Override
	public void register() {
		qe.registerQuestNpc(TRACK_ID).addOnQuestStart(QUEST_ID);
		qe.registerQuestNpc(TRACK_ID).addOnTalkEvent(QUEST_ID);
		qe.registerQuestNpc(ROYER_ID).addOnTalkEvent(QUEST_ID);
		qe.registerQuestNpc(GESTANERK_ID).addOnTalkEvent(QUEST_ID);
		qe.registerQuestNpc(KASIS_ID).addOnTalkEvent(QUEST_ID);
		qe.registerQuestNpc(KAKITI_ID).addOnKillEvent(QUEST_ID);
		qe.registerQuestNpc(MUMU_HAM_ID).addOnKillEvent(QUEST_ID);
		qe.registerQuestNpc(HAMERUN_ID).addOnKillEvent(QUEST_ID);
		qe.registerOnEnterWorld(QUEST_ID);
		qe.registerOnEnterZone(ZoneName.get("HARAMEL_TOWER_300200000"), QUEST_ID);
		qe.registerOnLevelUp(QUEST_ID);
	}

	@Override
	public boolean onEnterWorldEvent(QuestEnv env) {
		Player player = env.getPlayer();
		QuestState qs = player.getQuestStateList().getQuestState(QUEST_ID);
		if (qs == null || qs.getStatus() == QuestStatus.NONE) {
			env.setQuestId(QUEST_ID);
			startQuestAndRefreshList(env);
			qs = player.getQuestStateList().getQuestState(QUEST_ID);
		}

		if (qs != null && qs.getStatus() != QuestStatus.COMPLETE && player.getWorldId() == 300200000) {
			// The Elyos Royer and his instance companion are spawned by the quest, like Cheska for Asmodians.
			int instanceId = player.getInstanceId();
			QuestService.spawnQuestNpc(300200000, instanceId, ROYER_ID, 141.7932f, 22.274172f, 144.2455f, (byte) 0);
			QuestService.spawnQuestNpc(300200000, instanceId, 799994, 221.85893f, 351.66858f, 141.01141f, (byte) 0);

			// Entering Haramel initializes the instance chapter.
			if (qs.getStatus() == QuestStatus.START && qs.getQuestVarById(0) < 2) {
				qs.setQuestVar(2);
				env.setQuestId(QUEST_ID);
				updateQuestStatus(env);
			}
		}
		return false;
	}

	@Override
	public boolean onDialogEvent(QuestEnv env) {
		Player player = env.getPlayer();
		QuestState qs = player.getQuestStateList().getQuestState(QUEST_ID);
		int targetId = env.getTargetId();
		DialogAction dialog = env.getDialog();

		if (qs == null || qs.getStatus() == QuestStatus.NONE) {
			if (targetId == TRACK_ID) {
				if (dialog == DialogAction.QUEST_SELECT) {
					return sendQuestDialog(env, 1011);
				}
				return sendQuestStartDialog(env);
			}
			return false;
		}

		if (qs.getStatus() == QuestStatus.START) {
			int step = qs.getQuestVarById(0);
			if (targetId == TRACK_ID && dialog == DialogAction.USE_OBJECT) {
				changeQuestStep(env, 0, 1, false);
				return true;
			}
			if (targetId == ROYER_ID && step == 2) {
				if (dialog == DialogAction.QUEST_SELECT) {
					return sendQuestDialog(env, 1693);
				}
				if (dialog == DialogAction.SETPRO3) {
					return defaultCloseDialog(env, 2, 3);
				}
			}
			if (targetId == GESTANERK_ID) {
				if (dialog == DialogAction.QUEST_SELECT) {
					return sendQuestDialog(env, step == 7 ? 3398 : 3057);
				}
				if (dialog == DialogAction.CHECK_USER_HAS_QUEST_ITEM && step == 6) {
					return checkQuestItems(env, 6, 7, false, 10000, 10001);
				}
				if (dialog == DialogAction.SETPRO8 && step == 7) {
					return defaultCloseDialog(env, 7, 8);
				}
			}
		} else if (qs.getStatus() == QuestStatus.REWARD && targetId == KASIS_ID) {
			if (dialog == DialogAction.USE_OBJECT) {
				return sendQuestDialog(env, 10002);
			}
			if (dialog == DialogAction.SELECT_QUEST_REWARD) {
				return sendQuestDialog(env, 5);
			}
			if (dialog == DialogAction.SELECTED_QUEST_NOREWARD) {
				return sendQuestEndDialog(env);
			}
		}
		return false;
	}

	@Override
	public boolean onKillEvent(QuestEnv env) {
		Player player = env.getPlayer();
		QuestState qs = player.getQuestStateList().getQuestState(QUEST_ID);
		if (qs == null || qs.getStatus() != QuestStatus.START) {
			return false;
		}

		int step = qs.getQuestVarById(0);
		int targetId = env.getTargetId();
		if (targetId == KAKITI_ID && step == 3) {
			qs.setQuestVar(4);
		} else if (targetId == MUMU_HAM_ID && step == 5) {
			qs.setQuestVar(6);
		} else if (targetId == HAMERUN_ID && step == 8) {
			qs.setStatus(QuestStatus.REWARD);
		} else {
			return false;
		}

		updateQuestStatus(env);
		return true;
	}

	@Override
	public boolean onEnterZoneEvent(QuestEnv env, ZoneName zoneName) {
		QuestState qs = env.getPlayer().getQuestStateList().getQuestState(QUEST_ID);
		if (qs != null && qs.getStatus() == QuestStatus.START && qs.getQuestVarById(0) == 4
			&& zoneName == ZoneName.get("HARAMEL_TOWER_300200000")) {
			qs.setQuestVar(5);
			updateQuestStatus(env);
			return true;
		}
		return false;
	}

	@Override
	public boolean onLvlUpEvent(QuestEnv env) {
		return startUnlockedQuestAndRefreshList(env);
	}
}
