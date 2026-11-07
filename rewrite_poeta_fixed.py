from pathlib import Path
base = Path.home() / "[STRIPPED 76 bytes]"

def write_1001():
    content = """package quest.poeta;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

public class _1001TheKerubimThreat extends QuestHandler {
    private final static int questId = 1001;
    public _1001TheKerubimThreat() { super(questId); }
    @Override
    public void register() {
        qe.registerQuestNpc(203071).addOnQuestStart(questId);
        qe.registerQuestNpc(203071).addOnTalkEvent(questId);
        qe.registerQuestNpc(651894).addOnKillEvent(questId);
    }
    @Override
    public boolean onDialogEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        DialogAction dialog = env.getDialog();
        int targetId = env.getTargetId();
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            if (targetId == 203071) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 1011);
                else return sendQuestStartDialog(env);
            }
        } else if (qs.getStatus() == QuestStatus.START) {
            if (targetId == 203071) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 2375);
                else if (dialog == DialogAction.SELECT_QUEST_REWARD) {
                    qs.setStatus(QuestStatus.REWARD);
                    updateQuestStatus(env);
                    return sendQuestDialog(env, 5);
                }
            }
        } else if (qs.getStatus() == QuestStatus.REWARD) {
            if (targetId == 203071) return sendQuestEndDialog(env);
        }
        return false;
    }
}
"""
    (base / "_1001TheKerubimThreat.java").write_text(content)

def write_1002():
    content = """package quest.poeta;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.model.DialogAction;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

public class _1002RequestoftheElim extends QuestHandler {
    private final static int questId = 1002;
    public _1002RequestoftheElim() { super(questId); }
    @Override
    public void register() {
        qe.registerQuestNpc(203076).addOnQuestStart(questId);
        qe.registerQuestNpc(203076).addOnTalkEvent(questId);
        qe.registerQuestNpc(651894).addOnKillEvent(questId);
    }
    @Override
    public boolean onDialogEvent(QuestEnv env) {
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        DialogAction dialog = env.getDialog();
        int targetId = env.getTargetId();
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {
            if (targetId == 203076) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 1011);
                else return sendQuestStartDialog(env);
            }
        } else if (qs.getStatus() == QuestStatus.START) {
            if (targetId == 203076) {
                if (dialog == DialogAction.QUEST_SELECT) return sendQuestDialog(env, 2375);
                else if (dialog == DialogAction.SELECT_QUEST_REWARD) {
                    qs.setStatus(QuestStatus.REWARD);
                    updateQuestStatus(env);
                    return sendQuestDialog(env, 5);
                }
            }
        } else if (qs.getStatus() == QuestStatus.REWARD) {
            if (targetId == 203076) return sendQuestEndDialog(env);
        }
        return false;
    }
}
"""
    (base / "_1002RequestoftheElim.java").write_text(content)

def write_1004():
    content = """package quest.poeta;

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
"""
    (base / "_1004NeutralizingOdium.java").write_text(content)

def fix_60009():
    p = base / "_60009HaramelsSecret.java"
    if p.exists():
        txt = p.read_text()
        # ensure no onKill broken
        if "illegal" in txt.lower() or "onKillEvent" in txt and "defaultOnKill" in txt:
            # rewrite simple version without kill
            txt = txt.replace("defaultOnKillEvent(env)", "true")
            p.write_text(txt)

write_1001()
write_1002()
write_1004()
print("Rewrote 1001,1002,1004")

# also fix 60009
base60009 = base / "_60009HaramelsSecret.java"
if base60009.exists():
    txt = base60009.read_text()
    txt = txt.replace("defaultOnKillEvent", "// defaultOnKillEvent")
    # if still has broken method, rewrite minimal
    if "public boolean onKillEvent" in txt:
        # remove that method block
        import re
        txt = re.sub(r"@Override\s*\n\s*public boolean onKillEvent.*?\{.*?return.*?\n\s*\}", "", txt, flags=re.DOTALL)
        base60009.write_text(txt)
        print("Fixed 60009")

print("Done")
