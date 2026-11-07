package quest.eltnen;

import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

/**
 * 1044 Testing Flight Skills - retail 7.9
 * Based on aioncodex.com/ru/quest/1044/ - Abyss Entry
 * Category: Abyss Entry Quest, Level 25, Elyos
 * Start NPC: Telemachus 203901 in Eltnen
 * End NPC: Albimanus 203902
 * Start condition: finished quest 1922
 * 
 * Retail 7.9: uses flying rings
 */
public class _1044TestingFlightSkills extends QuestHandler {
    private final static int questId = 1044;
    
    public _1044TestingFlightSkills() { 
        super(questId); 
    }
    
    @Override
    public void register() {
        qe.registerQuestNpc(203901).addOnQuestStart(questId);
        qe.registerQuestNpc(203901).addOnTalkEvent(questId);
        qe.registerQuestNpc(203902).addOnTalkEvent(questId);
        // 7.9: no registerOnQuestFinish, use default condition via quest_data.xml
        // 7.9: flying rings registration is handled via generic - quest_data.xml provides rings
    }
    
    @Override
    public boolean onDialogEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        int targetId = env.getTargetId();
        DialogAction dialog = env.getDialog();
        
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            if (targetId == 203901) {
                if (dialog == DialogAction.QUEST_SELECT) {
                    return sendQuestDialog(env, 1011);
                } else {
                    return sendQuestStartDialog(env);
                }
            }
        } else if (qs.getStatus() == QuestStatus.START) {
            int var = qs.getQuestVarById(0);
            if (targetId == 203902) {
                if (dialog == DialogAction.QUEST_SELECT) {
                    if (var == 6) {
                        return sendQuestDialog(env, 10002);
                    } else {
                        return sendQuestDialog(env, 10001);
                    }
                } else if (dialog == DialogAction.SELECT_QUEST_REWARD) {
                    qs.setQuestVar(1);
                    qs.setStatus(QuestStatus.REWARD);
                    updateQuestStatus(env);
                    return sendQuestDialog(env, 5);
                }
            }
        } else if (qs.getStatus() == QuestStatus.REWARD) {
            if (targetId == 203901) {
                return sendQuestEndDialog(env);
            }
        }
        return false;
    }
}
