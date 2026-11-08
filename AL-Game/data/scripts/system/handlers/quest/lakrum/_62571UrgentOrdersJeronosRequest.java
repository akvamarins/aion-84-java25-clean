package quest.lakrum;

import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

public class _62571UrgentOrdersJeronosRequest extends QuestHandler {
    private final static int questId = 62571;
    private final static int WORLD_LAKRUM = 600200000;
    private final static int KILL_COUNT = 5;

    public _62571UrgentOrdersJeronosRequest() {
        super(questId);
    }

    @Override
    public void register() {
        qe.registerQuestNpc(836594).addOnQuestStart(questId);
        qe.registerQuestNpc(836594).addOnTalkEvent(questId);
        qe.registerOnKillInWorld(WORLD_LAKRUM, questId);
        qe.registerOnKillInWorld(800050000, questId); // Lakrum Garrison map, tot ze garrison
    }

    @Override
    public boolean onLvlUpEvent(QuestEnv env) {
        return defaultOnLvlUpEvent(env, 1000, true);
    }

    @Override
    public boolean onKillInWorldEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        if (qs == null || qs.getStatus() != QuestStatus.START) {
            return false;
        }
        int var = qs.getQuestVarById(0);
        if (var < KILL_COUNT) {
            qs.setQuestVarById(0, var + 1);
            if (var + 1 == KILL_COUNT) {
                qs.setStatus(QuestStatus.REWARD);
            }
            updateQuestStatus(env);
            return true;
        }
        return false;
    }

    @Override
    public boolean onDialogEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        DialogAction dialog = env.getDialog();
        int targetId = env.getTargetId();
        if (qs == null || qs.getStatus() == QuestStatus.NONE || qs.canRepeat()) {
            if (targetId == 836594) {
                switch (dialog) {
                    case QUEST_SELECT: {
                        return sendQuestDialog(env, 4762);
                    }
                    case QUEST_ACCEPT_1:
                    case QUEST_ACCEPT_SIMPLE: {
                        return sendQuestStartDialog(env);
                    }
                    case QUEST_REFUSE_SIMPLE: {
                        return closeDialogWindow(env);
                    }
                    default:
                        break;
                }
            }
        } else if (qs.getStatus() == QuestStatus.START) {
            if (targetId == 836594) {
                switch (dialog) {
                    case QUEST_SELECT: {
                        return sendQuestDialog(env, 1011);
                    }
                    case FINISH_DIALOG: {
                        return sendQuestSelectionDialog(env);
                    }
                    default:
                        break;
                }
            }
        } else if (qs.getStatus() == QuestStatus.REWARD) {
            if (targetId == 836594) {
                switch (dialog) {
                    case QUEST_SELECT: {
                        return sendQuestDialog(env, 1352);
                    }
                    case SELECT_QUEST_REWARD: {
                        return sendQuestEndDialog(env);
                    }
                    default:
                        break;
                }
            }
        }
        return false;
    }
}
