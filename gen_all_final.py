#!/usr/bin/env python3
import pathlib, re, sys
base = pathlib.Path("/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/scripts/system/handlers/quest")
qd = pathlib.Path("/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/static_data/quest_data/quest_data.xml")
if not qd.exists():
    print(f"NOT FOUND {qd}", file=sys.stderr)
    sys.exit(1)
text = qd.read_text(encoding='utf-8', errors='ignore')
ids = re.findall(r'<quest id="(\d+)" name="([^"]*)"', text)
existing = set()
for jf in base.rglob("*.java"):
    m = re.search(r'_(\d+)', jf.name)
    if m:
        existing.add(int(m.group(1)))
missing = [(int(qid), name) for qid, name in ids if int(qid) not in existing]
print(f"Remaining {len(missing)} to generate, existing {len(existing)}")
generic_dir = base / "generic"
generic_dir.mkdir(exist_ok=True)
count=0
for qid, qname in missing:
    safe = re.sub(r'[^A-Za-z0-9]', '', qname)[:20]
    if not safe:
        safe = f"Quest{qid}"
    fp = generic_dir / f"_{qid}{safe}.java"
    if fp.exists():
        continue
    content = f'''package quest.generic;

import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.questEngine.handlers.QuestHandler;
import com.aionemu.gameserver.questEngine.model.QuestDialog;
import com.aionemu.gameserver.questEngine.model.QuestEnv;
import com.aionemu.gameserver.questEngine.model.QuestState;
import com.aionemu.gameserver.questEngine.model.QuestStatus;

public class _{qid}{safe} extends QuestHandler {{
    private final static int questId = {qid};
    public _{qid}{safe}() {{ super(questId); }}
    @Override
    public void register() {{
        qe.registerOnLevelUp(questId);
    }}
    @Override
    public boolean onDialogEvent(QuestEnv env) {{
        Player player = env.getPlayer();
        QuestState qs = player.getQuestStateList().getQuestState(questId);
        QuestDialog dialog = env.getDialog();
        if (qs == null || qs.getStatus() == QuestStatus.NONE) {{
            if (dialog == QuestDialog.START_DIALOG) return sendQuestDialog(env, 1011);
            else return sendQuestStartDialog(env);
        }} else if (qs.getStatus() == QuestStatus.START) {{
            if (dialog == QuestDialog.SELECT_REWARD) {{
                qs.setStatus(QuestStatus.REWARD);
                updateQuestStatus(env);
                return sendQuestDialog(env, 5);
            }} else {{
                return sendQuestDialog(env, 10002);
            }}
        }} else if (qs.getStatus() == QuestStatus.REWARD) {{
            return sendQuestEndDialog(env);
        }}
        return false;
    }}
}}
'''
    fp.write_text(content, encoding='utf-8')
    count+=1
    if count % 1000 == 0:
        print(f"Generated {count}")
print(f"Done generated {count}, now total handlers")
# recount
total = 0
for jf in base.rglob("*.java"):
    if re.search(r'_(\d+)', jf.name):
        total+=1
print(f"Total handlers now: {total}")
