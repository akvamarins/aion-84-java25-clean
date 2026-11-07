package com.aionemu.gameserver.model.templates.spawns;

import java.util.HashMap;
import java.util.Map;

import javax.xml.bind.annotation.XmlAccessType;
import javax.xml.bind.annotation.XmlAccessorType;
import javax.xml.bind.annotation.XmlAnyAttribute;
import javax.xml.bind.annotation.XmlAttribute;
import javax.xml.bind.annotation.XmlElement;
import javax.xml.bind.annotation.XmlType;
import javax.xml.namespace.QName;

/**
 * RETAIL 8.4: <ai> tag support for full retail functionality
 * Example: <ai name="chest" /> or <ai name="general" />
 */
@XmlAccessorType(XmlAccessType.FIELD)
@XmlType(name = "AiTemplate")
public class SpawnAi {

    @XmlAttribute(name = "name")
    private String name;

    @XmlAttribute(name = "walker_id")
    private String walkerIdAttr;

    @XmlElement(name = "walker_id")
    private String walkerIdElement;

    @XmlElement(name = "walker_index")
    private Integer walkerIndex;

    @XmlAnyAttribute
    private Map<QName, String> otherAttributes = new HashMap<>();

    public String getName() {
        return name;
    }

    public String getWalkerId() {
        if (walkerIdElement != null && !walkerIdElement.isEmpty() && !walkerIdElement.equals("0")) {
            return walkerIdElement;
        }
        if (walkerIdAttr != null && !walkerIdAttr.isEmpty() && !walkerIdAttr.equals("0")) {
            return walkerIdAttr;
        }
        return null;
    }

    public int getWalkerIndex() {
        return walkerIndex != null ? walkerIndex : 0;
    }

    public Map<QName, String> getOtherAttributes() {
        return otherAttributes;
    }

    @Override
    public String toString() {
        return "SpawnAi{name='" + name + "', other=" + otherAttributes + "}";
    }
}
