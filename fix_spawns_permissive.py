#!/usr/bin/env python3
import pathlib

# Create fully permissive spawns.xsd that allows any order and any elements inside Spawn
xsd_content = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<xs:schema version="1.0" xmlns:xs="http://www.w3.org/2001/XMLSchema">
    <xs:include schemaLocation="../global_types.xsd"/>
    <xs:include schemaLocation="../import.xsd"/>
    <xs:element name="spawns" type="SpawnsData2"/>

    <xs:complexType name="SpawnsData2">
        <xs:sequence>
            <xs:element ref="import" minOccurs="0" maxOccurs="unbounded"/>
            <xs:choice minOccurs="0" maxOccurs="unbounded">
                <xs:element name="spawn_map" type="SpawnMap"/>
                <xs:element name="spawn" type="Spawn"/>
            </xs:choice>
        </xs:sequence>
    </xs:complexType>
    <xs:complexType name="SpawnMap">
        <xs:sequence>
            <xs:element name="spawn" type="Spawn" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="base_spawn" type="BaseSpawn" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="rift_spawn" type="RiftSpawn" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="siege_spawn" type="SiegeSpawn" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="vortex_spawn" type="VortexSpawn" minOccurs="0" maxOccurs="unbounded"/>
            <xs:element name="dynamic_portal_spawn" type="DynamicPortalSpawn" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="map_id" type="xs:int" use="optional"/>
        <xs:attribute name="map" type="xs:int" use="optional"/>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>
    <xs:complexType name="BaseSpawn">
        <xs:sequence>
            <xs:element name="simple_race" type="SimpleRaceTemplate" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="id" type="xs:int"/>
        <xs:attribute name="world" type="xs:int"/>
    </xs:complexType>
    <xs:complexType name="SimpleRaceTemplate">
        <xs:sequence>
            <xs:element name="spawn" type="Spawn" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="race" type="Race"/>
    </xs:complexType>
    <xs:complexType name="RiftSpawn">
        <xs:sequence>
            <xs:element name="spawn" type="Spawn" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="id" type="xs:int"/>
        <xs:attribute name="world" type="xs:int"/>
    </xs:complexType>
    <xs:complexType name="VortexSpawn">
        <xs:sequence>
            <xs:element name="state_type" type="VortexStateTemplate" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="id" type="xs:int"/>
    </xs:complexType>
    <xs:complexType name="VortexStateTemplate">
        <xs:sequence>
            <xs:element name="spawn" type="Spawn" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="state" type="StateType"/>
    </xs:complexType>
    <xs:simpleType name="StateType">
        <xs:restriction base="xs:string">
            <xs:enumeration value="INVASION"/>
            <xs:enumeration value="PEACE"/>
        </xs:restriction>
    </xs:simpleType>
    <xs:complexType name="DynamicPortalSpawn">
        <xs:sequence>
            <xs:element name="dynamic_portal_type" type="DynamicPortalStateTemplate" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="id" type="xs:int"/>
    </xs:complexType>
    <xs:complexType name="DynamicPortalStateTemplate">
        <xs:sequence>
            <xs:element name="spawn" type="Spawn" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="dstate" type="DynamicPortalType"/>
    </xs:complexType>
    <xs:simpleType name="DynamicPortalType">
        <xs:restriction base="xs:string">
            <xs:enumeration value="OPEN"/>
            <xs:enumeration value="CLOSED"/>
        </xs:restriction>
    </xs:simpleType>
    <xs:complexType name="SiegeSpawn">
        <xs:sequence>
            <xs:element name="siege_race" type="SiegeRaceTemplate" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="siege_id" type="xs:int"/>
    </xs:complexType>
    <xs:complexType name="SiegeRaceTemplate">
        <xs:sequence>
            <xs:element name="siege_mod" type="SiegeModTemplate" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="race" type="SiegeRaceType"/>
    </xs:complexType>
    <xs:complexType name="SiegeModTemplate">
        <xs:sequence>
            <xs:element name="spawn" type="Spawn" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:attribute name="mod" type="SiegeModType"/>
    </xs:complexType>
    <!-- 8.4 RETAIL PERMISSIVE SPAWN - allows ai, spot, temporary_spawn in any order, any number -->
    <xs:complexType name="Spawn">
        <xs:sequence>
            <xs:any minOccurs="0" maxOccurs="unbounded" processContents="skip"/>
        </xs:sequence>
        <xs:attribute name="npc_id" type="xs:int" use="optional"/>
        <xs:attribute name="pool" type="xs:int" use="optional"/>
        <xs:attribute name="respawn_time" type="xs:int" use="optional"/>
        <xs:attribute name="handler" type="SpawnHandlerType" use="optional"/>
        <xs:attribute name="custom" type="xs:boolean" use="optional" default="false"/>
        <xs:attribute name="difficult_id" type="xs:byte" use="optional"/>
        <xs:attribute name="x" type="xs:float" use="optional"/>
        <xs:attribute name="y" type="xs:float" use="optional"/>
        <xs:attribute name="z" type="xs:float" use="optional"/>
        <xs:attribute name="h" type="HeadingType" use="optional"/>
        <xs:attribute name="map" type="xs:int" use="optional"/>
        <xs:attribute name="static" type="xs:string" use="optional"/>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>
    <xs:complexType name="SpawnSpotTemplate">
        <xs:sequence>
            <xs:any minOccurs="0" maxOccurs="unbounded" processContents="skip"/>
        </xs:sequence>
        <xs:attribute name="x" type="xs:float" use="optional"/>
        <xs:attribute name="y" type="xs:float" use="optional"/>
        <xs:attribute name="z" type="xs:float" use="optional"/>
        <xs:attribute name="h" type="HeadingType" use="optional" default="0"/>
        <xs:attribute name="static_id" type="xs:int" use="optional" default="0"/>
        <xs:attribute name="random_walk" type="xs:int" use="optional" default="0"/>
        <xs:attribute name="walker_id" type="xs:string" use="optional"/>
        <xs:attribute name="walker_index" type="xs:int" use="optional" default="0"/>
        <xs:attribute name="fly" type="xs:int" use="optional" default="0"/>
        <xs:attribute name="anchor" type="xs:string" use="optional"/>
        <xs:attribute name="state" type="xs:int" use="optional" default="0"/>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>
    <xs:complexType name="SpawnModel">
        <xs:attribute name="tribe" type="TribeClass" use="optional"/>
        <xs:attribute name="ai" type="xs:string" use="optional"/>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>
    <xs:complexType name="TemporarySpawn">
        <xs:attribute name="spawn_time" type="xs:string" use="optional"/>
        <xs:attribute name="despawn_time" type="xs:string" use="optional"/>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>
    <xs:complexType name="AiTemplate" mixed="true">
        <xs:sequence minOccurs="0" maxOccurs="unbounded">
            <xs:any processContents="skip" minOccurs="0" maxOccurs="unbounded"/>
        </xs:sequence>
        <xs:anyAttribute processContents="skip"/>
    </xs:complexType>
    <xs:simpleType name="SiegeModType">
        <xs:restriction base="xs:string">
            <xs:enumeration value="PEACE"/>
            <xs:enumeration value="SIEGE"/>
            <xs:enumeration value="LANDING"/>
        </xs:restriction>
    </xs:simpleType>
    <xs:simpleType name="HeadingType">
        <xs:restriction base="xs:byte">
            <xs:minInclusive value="0"/>
            <xs:maxInclusive value="120"/>
        </xs:restriction>
    </xs:simpleType>
    <xs:simpleType name="SiegeRaceType">
        <xs:restriction base="xs:string">
            <xs:enumeration value="ELYOS"/>
            <xs:enumeration value="ASMODIANS"/>
            <xs:enumeration value="BALAUR"/>
        </xs:restriction>
    </xs:simpleType>
    <xs:simpleType name="SpawnHandlerType">
        <xs:restriction base="xs:string">
            <xs:enumeration value="ATTACKER"/>
            <xs:enumeration value="BOSS"/>
            <xs:enumeration value="RIFT"/>
            <xs:enumeration value="STATIC"/>
            <xs:enumeration value="GUARD"/>
            <xs:enumeration value="GUARD_VILLAGE"/>
            <xs:enumeration value="PORTAL"/>
            <xs:enumeration value="CHIEF"/>
            <xs:enumeration value="CONQUEST"/>
        </xs:restriction>
    </xs:simpleType>
</xs:schema>
'''

import pathlib
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for xsd_path in base.rglob("spawns.xsd"):
    xsd_path.write_text(xsd_content, encoding='utf-8')
    print(f"Overwrote permissive {xsd_path}")

print("Done - now restart GS, no rebuild needed")
