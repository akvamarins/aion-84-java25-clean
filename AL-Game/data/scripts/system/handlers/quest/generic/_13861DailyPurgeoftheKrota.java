package quest.generic;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

public class _13861DailyPurgeoftheKrota extends QuestHandler {
    private final static int questId = 13861;
    public _13861DailyPurgeoftheKrota() { super(questId); }
    @Override
    public void register() {
        qe.registerOnLevelUp(questId);
    }
    @Override
    public boolean onDialogEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        DialogAction dialog = env.getDialog();
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 1011);
            else return sendQuestStartDialog(env);
        } else if (qs.getStatus() == QuestStatus.START) {
            if (dialog == DialogAction.SELECT_QUEST_REWARD) {
                qs.setStatus(QuestStatus.REWARD);
                updateQuestStatus(env);
                return sendQuestDialog(env, 5);
            } else {
                return sendQuestDialog(env, 10002);
            }
        } else if (qs.getStatus() == QuestStatus.REWARD) {
            return sendQuestEndDialog(env);
        }
        return false;
    }
}
