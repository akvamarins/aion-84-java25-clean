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

import javax.xml.bind.annotation.XmlAccessType;
import javax.xml.bind.annotation.XmlAccessorType;
import javax.xml.bind.annotation.XmlAttribute;
import javax.xml.bind.annotation.XmlElement;
import javax.xml.bind.annotation.XmlType;

import com.aionemu.gameserver.model.TribeClass;

/**
 * @author Rolandas
 * RETAIL 8.4 FULL: supports walker_id, tribe as elements too
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "SpawnModel")
public class SpawnModel {

	@XmlAttribute(name = "tribe")
	private TribeClass tribe;
	@XmlAttribute(name = "ai")
	private String ai;

	@XmlElement(name = "walker_id")
	private String walkerIdElement;

	@XmlElement(name = "tribe")
	private String tribeElement;

	@XmlElement(name = "ai")
	private SpawnAi aiElement;

	/**
	 * @return the tribe
	 */
	public TribeClass getTribe() {
		if (tribe == null && tribeElement != null) {
			try {
				return TribeClass.valueOf(tribeElement.toUpperCase());
			} catch (Exception e) {
				return null;
			}
		}
		return tribe;
	}

	/**
	 * @return the ai
	 */
	public String getAi() {
		if (ai == null && aiElement != null) {
			return aiElement.getName();
		}
		return ai;
	}

	public String getWalkerId() {
		return walkerIdElement;
	}
}
