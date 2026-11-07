/**
 * This file is part of Aion-Lightning <aion-lightning.org>.
 *
 *  Aion-Lightning is free software: you can redistribute it and/or modify
 *  it under the terms of the GNU General Public License as published by
 *  the Free Software Foundation, either version 3 of the License, or
 *  (at your option) any later version.
 *
 *  Aion-Lightning is distributed in the hope that it will be useful,
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *  GNU General Public License for more details. *
 *  You should have received a copy of the GNU General Public License
 *  along with Aion-Lightning.
 *  If not, see <http://www.gnu.org/licenses/>.
 */
package com.aionemu.gameserver.model.templates.spawns;

import java.util.ArrayList;
import java.util.List;

import javax.xml.bind.Marshaller;
import javax.xml.bind.annotation.XmlAccessType;
import javax.xml.bind.annotation.XmlAccessorType;
import javax.xml.bind.annotation.XmlAnyElement;
import javax.xml.bind.annotation.XmlAttribute;
import javax.xml.bind.annotation.XmlElement;
import javax.xml.bind.annotation.XmlTransient;
import javax.xml.bind.annotation.XmlType;

import com.aionemu.gameserver.model.templates.event.EventTemplate;
import com.aionemu.gameserver.spawnengine.SpawnHandlerType;

/**
 * @author xTz
 * @modified Rolandas
 * RETAIL 8.4 FULL: direct coords + retail <ai> tag support (no stubs)
 * FIX 2026-11-06: walker_id at <spawn> level + inside <temporary_spawn> was
 * validated but dropped by JAXB (no field) -> NPCs never walked. Now parsed
 * and propagated to spots that have no own walker_id, full retail 1:1.
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "Spawn")
public class Spawn {

	@XmlAttribute(name = "npc_id", required = true)
	private int npcId;
	@XmlAttribute(name = "respawn_time")
	private Integer respawnTime = 0;
	@XmlAttribute(name = "pool")
	private Integer pool = 0;
	@XmlAttribute(name = "difficult_id")
	private byte difficultId;
	@XmlAttribute(name = "custom")
	private Boolean isCustom = false;
	@XmlAttribute(name = "handler")
	private SpawnHandlerType handler;
	// 8.4 RETAIL FIX: direct spawn attributes (map, x, y, z, h) for files like 400080000.xml
	@XmlAttribute(name = "map")
	private Integer map;
	@XmlAttribute(name = "x")
	private Float x;
	@XmlAttribute(name = "y")
	private Float y;
	@XmlAttribute(name = "z")
	private Float z;
	@XmlAttribute(name = "h")
	private Integer h;
	// RETAIL 8.4: walker_id as attribute on <spawn>
	@XmlAttribute(name = "walker_id")
	private String walkerIdAttr;
	@XmlAttribute(name = "walker_index")
	private Integer walkerIdxAttr;
	@XmlElement(name = "temporary_spawn")
	private TemporarySpawn temporaySpawn;
	@XmlElement(name = "spot")
	private List<SpawnSpotTemplate> spawnTemplates;
	// RETAIL 8.4: <ai> tag - full retail functionality
	@XmlElement(name = "ai")
	private List<SpawnAi> aiTemplates;
	// RETAIL 8.4: walker_id as element on <spawn> - <spawn><walker_id>...</walker_id></spawn>
	@XmlElement(name = "walker_id")
	private String walkerIdElement;
	@XmlElement(name = "walker_index")
	private Integer walkerIdxElement;
	@XmlElement(name = "model")
	private SpawnModel model;
	// Fallback for any other unknown tags (future-proof, no warnings)
	@XmlAnyElement(lax = true)
	private List<Object> any;
	@XmlTransient
	private EventTemplate eventTemplate;

	public Spawn() {
	}

	public Spawn(int npcId, int respawnTime, SpawnHandlerType handler) {
		this.npcId = npcId;
		this.respawnTime = respawnTime;
		this.handler = handler;
	}

	void beforeMarshal(Marshaller marshaller) {
		if (pool == 0) {
			pool = null;
		}
		if (isCustom == false) {
			isCustom = null;
		}
	}

	void afterMarshal(Marshaller marshaller) {
		if (isCustom == null) {
			isCustom = false;
		}
		if (pool == null) {
			pool = 0;
		}
	}

	public int getNpcId() {
		return npcId;
	}

	public int getPool() {
		return pool;
	}

	public TemporarySpawn getTemporarySpawn() {
		return temporaySpawn;
	}

	public int getRespawnTime() {
		return respawnTime;
	}

	public SpawnHandlerType getSpawnHandlerType() {
		return handler;
	}

	/**
	 * RETAIL 8.4: walker_id can be on <spawn>, inside <temporary_spawn>,
	 * inside <model> or on <spot>. Resolve in that priority and propagate
	 * to spots that have no own walker_id, so the spawn engine always sees it.
	 */
	public String getWalkerId() {
		if (walkerIdElement != null && !walkerIdElement.isEmpty() && !walkerIdElement.equals("0")) {
			return walkerIdElement;
		}
		if (walkerIdAttr != null && !walkerIdAttr.isEmpty() && !walkerIdAttr.equals("0")) {
			return walkerIdAttr;
		}
		if (temporaySpawn != null && temporaySpawn.getWalkerId() != null && !temporaySpawn.getWalkerId().isEmpty() && !temporaySpawn.getWalkerId().equals("0")) {
			return temporaySpawn.getWalkerId();
		}
		if (model != null && model.getWalkerId() != null && !model.getWalkerId().isEmpty() && !model.getWalkerId().equals("0")) {
			return model.getWalkerId();
		}
		if (aiTemplates != null) {
			for (SpawnAi ai : aiTemplates) {
				if (ai != null && ai.getWalkerId() != null && !ai.getWalkerId().isEmpty()) {
					return ai.getWalkerId();
				}
			}
		}
		return null;
	}

	public int getWalkerIndex() {
		if (walkerIdxElement != null) {
			return walkerIdxElement;
		}
		if (walkerIdxAttr != null) {
			return walkerIdxAttr;
		}
		if (temporaySpawn != null) {
			return temporaySpawn.getWalkerIndex();
		}
		return 0;
	}

	public SpawnModel getModel() {
		return model;
	}

	public List<SpawnSpotTemplate> getSpawnSpotTemplates() {
		if (spawnTemplates == null) {
			spawnTemplates = new ArrayList<SpawnSpotTemplate>();
		}
		// 8.4 FIX: if direct x,y,z,h present and no spots, create spot from them
		if (spawnTemplates.isEmpty() && x != null && y != null && z != null) {
			int heading = h != null ? h : 0;
			String wId = getWalkerId();
			int wIdx = getWalkerIndex();
			spawnTemplates.add(new SpawnSpotTemplate(x, y, z, (byte) heading, 0, wId, wIdx));
		} else {
			// Propagate spawn-level walker_id to spots without own walker_id
			String wId = getWalkerId();
			if (wId != null && !wId.isEmpty()) {
				for (SpawnSpotTemplate spot : spawnTemplates) {
					if (spot != null && (spot.getWalkerId() == null || spot.getWalkerId().isEmpty())) {
						spot.setWalkerId(wId);
					}
				}
			}
		}
		return spawnTemplates;
	}

	public List<SpawnAi> getAiTemplates() {
		return aiTemplates;
	}

	/**
	 * RETAIL: returns first AI name from <ai> tags if present, else null
	 */
	public String getRetailAiName() {
		if (aiTemplates != null && !aiTemplates.isEmpty()) {
			for (SpawnAi ai : aiTemplates) {
				if (ai != null && ai.getName() != null && !ai.getName().isEmpty()) {
					return ai.getName();
				}
			}
		}
		return null;
	}

	public Integer getMap() {
		return map;
	}

	public Float getDirectX() {
		return x;
	}

	public Float getDirectY() {
		return y;
	}

	public Float getDirectZ() {
		return z;
	}

	public Integer getDirectH() {
		return h;
	}

	public void addSpawnSpot(SpawnSpotTemplate template) {
		getSpawnSpotTemplates().add(template);
	}

	public boolean isCustom() {
		return isCustom == null ? false : isCustom;
	}

	public void setCustom(boolean isCustom) {
		this.isCustom = isCustom;
	}

	public boolean isEventSpawn() {
		return eventTemplate != null;
	}

	public EventTemplate getEventTemplate() {
		return eventTemplate;
	}

	public void setEventTemplate(EventTemplate eventTemplate) {
		this.eventTemplate = eventTemplate;
	}

	public byte getDifficultId() {
		return difficultId;
	}
}
