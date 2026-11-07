package quest.minion;

import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.model.Race;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.model.gameobjects.Item;
import com.aionemu.gameserver.questEngine.handlers.HandlerResult;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;
import com.aionemu.gameserver.services.QuestService;

public class _19900NewCompanionsMinions extends QuestHandler {

    private static final int questId = 19900;
    private static final int NPC_JOWYN = 836073;
    private static final int ITEM_LESSER = 190080010; // Lesser Minion Contract quest_15545a - retail

    public _19900NewCompanionsMinions() {
        super(questId);
    }

    @Override
    public void register() {
        qe.registerQuestNpc(NPC_JOWYN).addOnQuestStart(questId);
        qe.registerQuestNpc(NPC_JOWYN).addOnTalkEvent(questId);
        qe.registerOnLevelUp(questId);
        qe.registerOnEnterWorld(questId);
        qe.registerQuestItem(ITEM_LESSER, questId);
    }

    private boolean tryStartQuest(QuestEnv env) {
        Player player = env.getPlayer();
        if (player == null) return false;
        if (player.getRace() != Race.ELYOS) return false;
        if (player.getLevel() < 10) return false;
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        if (qs != null && qs.getStatus() != QuestStatus.NONE) return false;
        env.setQuestId(questId);
        if (QuestService.startQuest(env)) {
            if (player.getInventory().getItemCountByItemId(ITEM_LESSER) == 0) {
                giveQuestItem(env, ITEM_LESSER, 1);
            }
            return true;
        }
        return false;
    }

    @Override
    public boolean onLvlUpEvent(QuestEnv env) {
        return tryStartQuest(env);
    }

    @Override
    public boolean onEnterWorldEvent(QuestEnv env) {
        return tryStartQuest(env);
    }

    @Override
    public HandlerResult onItemUseEvent(QuestEnv env, Item item) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        if (qs == null || qs.getStatus() != QuestStatus.START) return HandlerResult.UNKNOWN;
        if (qs.getQuestVarById(0) == 0 && item.getItemId() == ITEM_LESSER) {
            qs.setQuestVar(1);
            updateQuestStatus(env);
            return HandlerResult.fromBoolean(sendQuestDialog(env, 4));
        }
        return HandlerResult.UNKNOWN;
    }

    @Override
    public boolean onDialogEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        if (player.getRace() != Race.ELYOS) return false;
        int targetId = env.getTargetId();
        DialogAction dialog = env.getDialog();

        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            if (targetId == NPC_JOWYN && dialog == DialogAction.QUEST_SELECT) {
                return sendQuestDialog(env, 1011);
            } else if (targetId == NPC_JOWYN) {
                if (QuestService.startQuest(env)) {
                    giveQuestItem(env, ITEM_LESSER, 1);
                    return sendQuestDialog(env, 1003);
                }
            }
            return false;
        }

        int var = qs.getQuestVarById(0);
        if (qs.getStatus() == QuestStatus.START) {
            if (targetId == NPC_JOWYN) {
                if (var == 0 && dialog == DialogAction.QUEST_SELECT) {
                    return sendQuestDialog(env, 1011);
                } else if (var == 1 && dialog == DialogAction.QUEST_SELECT) {
                    return sendQuestDialog(env, 1352);
                } else if (var == 1 && dialog == DialogAction.SELECT_QUEST_REWARD) {
                    qs.setStatus(QuestStatus.REWARD);
                    updateQuestStatus(env);
                    return sendQuestDialog(env, 5);
                }
            }
        } else if (qs.getStatus() == QuestStatus.REWARD) {
            if (targetId == NPC_JOWYN) {
                if (dialog == DialogAction.USE_OBJECT) {
                    return sendQuestDialog(env, 5);
                }
                return sendQuestEndDialog(env);
            }
        }
        return false;
    }
}
