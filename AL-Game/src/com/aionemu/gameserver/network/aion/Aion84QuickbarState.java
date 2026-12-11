package com.aionemu.gameserver.network.aion;

import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.WeakHashMap;

import com.aionemu.gameserver.model.gameobjects.player.Player;

/** Holds the quickbar configuration sent by the current 8.6 client. */
public final class Aion84QuickbarState {

	private static final Map<Player, Map<Integer, Action>> ACTIONS = new WeakHashMap<>();

	private Aion84QuickbarState() {
	}

	public static synchronized void replace(Player player, Map<Integer, Action> actions) {
		ACTIONS.put(player, Collections.unmodifiableMap(new HashMap<>(actions)));
	}

	public static synchronized Action get(Player player, int slot) {
		Map<Integer, Action> actions = ACTIONS.get(player);
		return actions == null ? null : actions.get(slot);
	}

	public static final class Action {
		private final int type;
		private final int id;

		public Action(int type, int id) {
			this.type = type;
			this.id = id;
		}

		public int getType() {
			return type;
		}

		public int getId() {
			return id;
		}
	}
}
