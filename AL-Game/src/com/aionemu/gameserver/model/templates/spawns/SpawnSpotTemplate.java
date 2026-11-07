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

import javax.xml.bind.Marshaller;
import javax.xml.bind.annotation.XmlAccessType;
import javax.xml.bind.annotation.XmlAccessorType;
import javax.xml.bind.annotation.XmlAttribute;
import javax.xml.bind.annotation.XmlElement;
import javax.xml.bind.annotation.XmlTransient;
import javax.xml.bind.annotation.XmlType;

/**
 * @author xTz
 * @modified Rolandas
 * RETAIL 8.4 FULL: supports walker_id as both attribute and element
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "SpawnSpotTemplate")
public class SpawnSpotTemplate {

	@XmlAttribute(name = "x", required = true)
	private float x;
	@XmlAttribute(name = "y", required = true)
	private float y;
	@XmlAttribute(name = "z", required = true)
	private float z;
	@XmlAttribute(name = "h", required = true)
	private byte h;
	@XmlAttribute(name = "static_id")
	private Integer staticId = 0;
	@XmlAttribute(name = "random_walk")
	private Integer randomWalk = 0;
	@XmlAttribute(name = "walker_id")
	private String walkerId;
	@XmlAttribute(name = "walker_index")
	private Integer walkerIdx;
	@XmlAttribute(name = "fly")
	private Integer fly = 0;
	@XmlAttribute(name = "anchor")
	private String anchor;
	@XmlAttribute(name = "state")
	private Integer state = 0;
	@XmlElement(name = "temporary_spawn")
	private TemporarySpawn temporaySpawn;
	@XmlElement(name = "model")
	private SpawnModel model;
	// RETAIL: walker_id can also be element
	@XmlElement(name = "walker_id")
	private String walkerIdElement;
	@XmlElement(name = "walker_index")
	private Integer walkerIdxElement;
	@XmlElement(name = "random_walk")
	private Integer randomWalkElement;
	@XmlElement(name = "static_id")
	private Integer staticIdElement;
	@XmlElement(name = "fly")
	private Integer flyElement;
	private static final Integer ZERO = new Integer(0);
	@XmlTransient
	private boolean fixed = false;

	public SpawnSpotTemplate() {
	}

	void beforeMarshal(Marshaller marshaller) {
		if (ZERO.equals(staticId)) {
			staticId = null;
		}
		if (ZERO.equals(fly)) {
			fly = null;
		}
		if (ZERO.equals(randomWalk)) {
			randomWalk = null;
		}
		if (ZERO.equals(state)) {
			state = null;
		}
		if (ZERO.equals(walkerIdx)) {
			walkerIdx = null;
		}
	}

	void afterMarshal(Marshaller marshaller) {
		if (staticId == null) {
			staticId = 0;
		}
		if (fly == null) {
			fly = 0;
		}
		if (randomWalk == null) {
			randomWalk = 0;
		}
		if (state == null) {
			state = 0;
		}
		if (walkerIdx == null) {
			walkerIdx = 0;
		}
	}

	public SpawnSpotTemplate(float x, float y, float z, byte h) {
		this.x = x;
		this.y = y;
		this.z = z;
		this.h = h;
	}

	public SpawnSpotTemplate(float x, float y, float z, byte h, int randomWalk, String walkerId, Integer walkerIndex) {
		this.x = x;
		this.y = y;
		this.z = z;
		this.h = h;
		if (randomWalk > 0) {
			this.randomWalk = randomWalk;
		}
		this.walkerId = walkerId;
		this.walkerIdx = walkerIndex;
	}

	public float getX() {
		return x;
	}

	public float getY() {
		return y;
	}

	public float getZ() {
		return z;
	}

	public byte getHeading() {
		return h;
	}

	public int getStaticId() {
		if (staticIdElement != null && (staticId == null || staticId == 0)) {
			return staticIdElement;
		}
		return staticId;
	}

	public void setStaticId(int staticId) {
		this.staticId = staticId;
	}

	public String getWalkerId() {
		if (walkerIdElement != null && !walkerIdElement.isEmpty() && !walkerIdElement.equals("0") && (walkerId == null || walkerId.isEmpty() || walkerId.equals("0"))) {
			return walkerIdElement;
		}
		if (walkerId != null && !walkerId.isEmpty() && !walkerId.equals("0")) {
			return walkerId;
		}
		return null;
	}

	public void setWalkerId(String walkerId) {
		this.walkerId = walkerId;
	}

	public int getWalkerIndex() {
		if (walkerIdxElement != null && (walkerIdx == null || walkerIdx == 0)) {
			return walkerIdxElement;
		}
		if (walkerIdx == null) {
			return 0;
		}
		return walkerIdx;
	}

	public int getRandomWalk() {
		if (randomWalkElement != null && (randomWalk == null || randomWalk == 0)) {
			return randomWalkElement;
		}
		return randomWalk;
	}

	public int getFly() {
		if (flyElement != null && (fly == null || fly == 0)) {
			return flyElement;
		}
		return fly;
	}

	public String getAnchor() {
		return anchor;
	}

	public SpawnModel getModel() {
		return model;
	}

	public int getState() {
		if (state == null) {
			return 0;
		}
		return state;
	}

	public TemporarySpawn getTemporarySpawn() {
		return temporaySpawn;
	}

	public void setZ(float z) {
		if (this.z > z && (this.z - z) > 0.5)
			this.fixed = true;
		this.z = z;
	}

	public boolean isFixed() {
		return fixed;
	}
}
