package quest.poeta;

import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

public class _60000PernosCall extends QuestHandler {
    private final static int questId = 60000;
    public _60000PernosCall() { super(questId); }
    @Override
    public void register() {
        qe.registerQuestNpc(820000).addOnTalkEvent(questId);
        qe.registerQuestNpc(790001).addOnTalkEvent(questId);
        qe.registerOnLevelUp(questId);
        qe.registerOnEnterWorld(questId);
    }

    @Override
    public boolean onEnterWorldEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            env.setQuestId(questId);
            return startQuestAndRefreshList(env);
        }
        return false;
    }

    @Override
    public boolean onLvlUpEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            env.setQuestId(questId);
            return startQuestAndRefreshList(env);
        }
        return startUnlockedQuestAndRefreshList(env);
    }

    @Override
    public boolean onDialogEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        int targetId = env.getTargetId();
        DialogAction dialog = env.getDialog();
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            if (targetId == 820000) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 1011);
                else return sendQuestStartDialog(env);
            }
        } else if (qs.getStatus() == QuestStatus.START) {
            if (targetId == 820000) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 1012);
                else if (dialog == DialogAction.SET_SUCCEED) {
                    qs.setQuestVar(1);
                    qs.setStatus(QuestStatus.REWARD);
                    updateQuestStatus(env);
                    return closeDialogWindow(env);
                }
            }
        } else if (qs.getStatus() == QuestStatus.REWARD) {
            if (targetId == 790001) {
                if (dialog == DialogAction.USE_OBJECT) return sendQuestDialog(env, 10002);
                else if (dialog == DialogAction.SELECT_QUEST_REWARD) return sendQuestDialog(env, 5);
                else return sendQuestEndDialog(env);
            }
        }
        return false;
    }
}
