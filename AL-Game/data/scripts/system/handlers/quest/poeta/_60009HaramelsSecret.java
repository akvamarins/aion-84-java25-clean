package quest.poeta;

import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

public class _60009HaramelsSecret extends QuestHandler {
    private final static int questId = 60009;
    public _60009HaramelsSecret() { super(questId); }
    @Override
    public void register() {
        qe.registerQuestNpc(203081).addOnQuestStart(questId);
        qe.registerQuestNpc(203081).addOnTalkEvent(questId);
        qe.registerQuestNpc(203083).addOnTalkEvent(questId);
        qe.registerQuestNpc(203085).addOnTalkEvent(questId);
        qe.registerOnLevelUp(questId);
    }
    @Override
    public boolean onDialogEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        int targetId = env.getTargetId();
        DialogAction dialog = env.getDialog();
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            if (targetId == 203081) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 1011);
                else return sendQuestStartDialog(env);
            }
        } else if (qs.getStatus() == QuestStatus.START) {
            int var = qs.getQuestVarById(0);
            if (targetId == 203083) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 1352);
                else if (dialog == DialogAction.SET_SUCCEED) {
                    qs.setQuestVar(1);
                    qs.setStatus(QuestStatus.REWARD);
                    updateQuestStatus(env);
                    return closeDialogWindow(env);
                }
            } else if (targetId == 203085) {
                if (dialog == DialogAction.QUEST_SELECT && var == 1) return sendQuestDialog(env, 2375);
            }
        } else if (qs.getStatus() == QuestStatus.REWARD) {
            if (targetId == 203081) return sendQuestEndDialog(env);
        }
        return false;
    }
}
