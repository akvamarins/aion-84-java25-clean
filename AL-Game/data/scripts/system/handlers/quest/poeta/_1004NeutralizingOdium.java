package quest.poeta;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

public class _1004NeutralizingOdium extends QuestHandler {
    private final static int questId = 1004;
    public _1004NeutralizingOdium() { super(questId); }
    @Override
    public void register() {
        qe.registerQuestNpc(203082).addOnQuestStart(questId);
        qe.registerQuestNpc(203082).addOnTalkEvent(questId);
        qe.registerQuestNpc(700030).addOnKillEvent(questId);
    }
    @Override
    public boolean onDialogEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        DialogAction dialog = env.getDialog();
        int targetId = env.getTargetId();
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            if (targetId == 203082) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 1011);
                else return sendQuestStartDialog(env);
            }
        } else if (qs.getStatus() == QuestStatus.START) {
            if (targetId == 203082) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 2375);
                else if (dialog == DialogAction.SELECT_QUEST_REWARD) {
                    qs.setStatus(QuestStatus.REWARD);
                    updateQuestStatus(env);
                    return sendQuestDialog(env, 5);
                }
            }
        } else if (qs.getStatus() == QuestStatus.REWARD) {
            if (targetId == 203082) return sendQuestEndDialog(env);
        }
        return false;
    }
}
