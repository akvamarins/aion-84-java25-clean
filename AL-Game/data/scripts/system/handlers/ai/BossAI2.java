package ai;

import com.aionemu.gameserver.ai2.AIName;
import com.aionemu.gameserver.ai2.NpcAI2;

/**
 * Fixed for Aion 8.4 - boss AI was missing, causing MISSING AI DECLARATION: [boss]
 * This AI makes boss behave like aggressive NPC with skills
 */
@AIName("boss")
public class BossAI2 extends NpcAI2 {
}
