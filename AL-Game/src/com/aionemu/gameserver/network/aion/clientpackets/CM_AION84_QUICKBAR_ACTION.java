package com.aionemu.gameserver.network.aion.clientpackets;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import com.aionemu.gameserver.dataholders.DataManager;
import com.aionemu.gameserver.model.gameobjects.Creature;
import com.aionemu.gameserver.model.gameobjects.player.Player;
import com.aionemu.gameserver.model.skill.PlayerSkillEntry;
import com.aionemu.gameserver.network.aion.Aion84QuickbarState;
import com.aionemu.gameserver.network.aion.AionClientPacket;
import com.aionemu.gameserver.network.aion.AionConnection.State;
import com.aionemu.gameserver.skillengine.model.SkillTemplate;

/** Handles the observed one-byte quickbar action request (0x02F7). */
public class CM_AION84_QUICKBAR_ACTION extends AionClientPacket {

	private static final Logger log = LoggerFactory.getLogger(CM_AION84_QUICKBAR_ACTION.class);
	private int action;

	public CM_AION84_QUICKBAR_ACTION(int opcode, State state, State... restStates) {
		super(opcode, state, restStates);
	}

	@Override
	protected void readImpl() {
		action = readC();
	}

	@Override
	protected void runImpl() {
		Player player = getConnection().getActivePlayer();
		Aion84QuickbarState.Action quickbarAction = Aion84QuickbarState.get(player, action);
		if (quickbarAction != null && quickbarAction.getId() == 50006) {
			attackTarget(player, action);
			return;
		}

		// The live Attack/Chat captures repeatedly use 0x18. Keep this branch
		// isolated from skill-slot resolution until its alternate action code is known.
		if (action == 0x18) {
			attackTarget(player, action);
			return;
		}

		if (quickbarAction == null || quickbarAction.getType() != 21) {
			log.debug("Ignoring unrecognized 8.6 quickbar action {} for {}", action, player.getName());
			return;
		}

		int skillId = quickbarAction.getId();
		PlayerSkillEntry skillEntry = player.getSkillList().getSkillEntry(skillId);
		SkillTemplate template = skillEntry == null ? DataManager.SKILL_DATA.getSkillTemplate(skillId) : skillEntry.getSkillTemplate();
		if (template == null || template.isPassive()) {
			log.warn("Quickbar slot {} references unavailable skill {} for {}", action, skillId, player.getName());
			return;
		}
		int level = skillEntry == null ? 1 : skillEntry.getSkillLevel();
		log.info("Using quickbar slot {}: skill {} level {} for {}", action, skillId, level, player.getName());
		player.getController().useSkill(template, 0, 0, 0, 0, 0, level);
	}

	private void attackTarget(Player player, int action) {
		if (player.getLifeStats().isAlreadyDead()) {
			return;
		}
		if (player.isProtectionActive()) {
			player.getController().stopProtectionActiveTask();
		}
		if (player.getTarget() instanceof Creature) {
			Creature target = (Creature) player.getTarget();
			log.debug("Quickbar attack action {} starts auto-attack on {} ({})", action, target.getName(), target.getObjectId());
			player.getController().startAutoAttack(target);
		}
		else {
			log.debug("Quickbar attack action {} has no creature target for {}", action, player.getName());
		}
	}
}
