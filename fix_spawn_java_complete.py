#!/usr/bin/env python3
import pathlib

spawn_java = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/model/templates/spawns/Spawn.java"
text = spawn_java.read_text(encoding='utf-8', errors='ignore')

# Add support for 8.4 retail direct spawn attributes: map, x, y, z, h
old = '''\t@XmlAttribute(name = "handler")
\tprivate SpawnHandlerType handler;
\t@XmlElement(name = "temporary_spawn")
\tprivate TemporarySpawn temporaySpawn;
\t@XmlElement(name = "spot")
\tprivate List<SpawnSpotTemplate> spawnTemplates;'''

new = '''\t@XmlAttribute(name = "handler")
\tprivate SpawnHandlerType handler;
\t// 8.4 RETAIL FIX: direct spawn attributes (map, x, y, z, h) for files like 400080000.xml
\t@XmlAttribute(name = "map")
\tprivate Integer map;
\t@XmlAttribute(name = "x")
\tprivate Float x;
\t@XmlAttribute(name = "y")
\tprivate Float y;
\t@XmlAttribute(name = "z")
\tprivate Float z;
\t@XmlAttribute(name = "h")
\tprivate Integer h;
\t@XmlElement(name = "temporary_spawn")
\tprivate TemporarySpawn temporaySpawn;
\t@XmlElement(name = "spot")
\tprivate List<SpawnSpotTemplate> spawnTemplates;'''

if old in text:
    text = text.replace(old, new)
    print("Added map,x,y,z,h fields to Spawn.java")
else:
    print("Old pattern not found, trying alternative")
    # Try to insert before temporary_spawn
    text = text.replace(
        '@XmlElement(name = "temporary_spawn")',
        '''@XmlAttribute(name = "map")\n\tprivate Integer map;\n\t@XmlAttribute(name = "x")\n\tprivate Float x;\n\t@XmlAttribute(name = "y")\n\tprivate Float y;\n\t@XmlAttribute(name = "z")\n\tprivate Float z;\n\t@XmlAttribute(name = "h")\n\tprivate Integer h;\n\t@XmlElement(name = "temporary_spawn")'''
    )

# Add getter for map and handling of direct coords in afterUnmarshal or getSpawnSpotTemplates
# Modify getSpawnSpotTemplates to create spot from direct attributes if present
old_getter = '''\tpublic List<SpawnSpotTemplate> getSpawnSpotTemplates() {
\t\tif (spawnTemplates == null) {
\t\t\tspawnTemplates = new ArrayList<SpawnSpotTemplate>();
\t\t}
\t\treturn spawnTemplates;
\t}'''

new_getter = '''\tpublic List<SpawnSpotTemplate> getSpawnSpotTemplates() {
\t\tif (spawnTemplates == null) {
\t\t\tspawnTemplates = new ArrayList<SpawnSpotTemplate>();
\t\t}
\t\t// 8.4 FIX: if direct x,y,z,h present and no spots, create spot from them
\t\tif (spawnTemplates.isEmpty() && x != null && y != null && z != null) {
\t\t\tint heading = h != null ? h : 0;
\t\t\tspawnTemplates.add(new SpawnSpotTemplate(x, y, z, heading, 0, null, 0));
\t\t}
\t\treturn spawnTemplates;
\t}

\tpublic Integer getMap() {
\t\treturn map;
\t}

\tpublic Float getDirectX() {
\t\treturn x;
\t}

\tpublic Float getDirectY() {
\t\treturn y;
\t}

\tpublic Float getDirectZ() {
\t\treturn z;
\t}

\tpublic Integer getDirectH() {
\t\treturn h;
\t}'''

if old_getter in text:
    text = text.replace(old_getter, new_getter)
    print("Fixed getSpawnSpotTemplates to handle direct coords")
else:
    print("Getter pattern not found")

# Also add import for ArrayList already exists

spawn_java.write_text(text, encoding='utf-8')
print(f"Written {spawn_java}")

# Now fix SpawnsData2.java to handle direct <spawn> under <spawns>
spawns_data2 = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/dataholders/SpawnsData2.java"
text2 = spawns_data2.read_text(encoding='utf-8', errors='ignore')

old_field2 = '''\t@XmlElement(name = "spawn_map", type = SpawnMap.class)
\tprotected List<SpawnMap> templates;'''

new_field2 = '''\t@XmlElement(name = "spawn_map", type = SpawnMap.class)
\tprotected List<SpawnMap> templates;
\t@XmlElement(name = "spawn", type = Spawn.class)
\tprotected List<Spawn> directSpawns;'''

if old_field2 in text2:
    text2 = text2.replace(old_field2, new_field2)
    print("Added directSpawns field to SpawnsData2.java")

# Fix afterUnmarshal to handle directSpawns
old_after = '''\tpublic void afterUnmarshal(Unmarshaller u, Object parent) {
\t\tif (templates != null) {'''

new_after = '''\tpublic void afterUnmarshal(Unmarshaller u, Object parent) {
\t\t// 8.4 FIX: handle direct <spawn map="..."> under <spawns>
\t\tif (directSpawns != null && !directSpawns.isEmpty()) {
\t\t\tif (templates == null) {
\t\t\t\ttemplates = new ArrayList<SpawnMap>();
\t\t\t}
\t\t\tjava.util.Map<Integer, SpawnMap> mapById = new java.util.HashMap<>();
\t\t\tfor (Spawn spawn : directSpawns) {
\t\t\t\tint mapId = 0;
\t\t\t\tif (spawn.getMap() != null) {
\t\t\t\t\tmapId = spawn.getMap();
\t\t\t\t} else {
\t\t\t\t\t// Try to get from direct fields or default
\t\t\t\t\tmapId = 400080000; // fallback, will be grouped
\t\t\t\t}
\t\t\t\tSpawnMap sm = mapById.get(mapId);
\t\t\t\tif (sm == null) {
\t\t\t\t\tsm = new SpawnMap(mapId);
\t\t\t\t\tmapById.put(mapId, sm);
\t\t\t\t\ttemplates.add(sm);
\t\t\t\t}
\t\t\t\tsm.addSpawns(spawn);
\t\t\t}
\t\t}
\t\tif (templates != null) {'''

if old_after in text2:
    text2 = text2.replace(old_after, new_after)
    print("Fixed afterUnmarshal in SpawnsData2.java")

spawns_data2.write_text(text2, encoding='utf-8')
print(f"Written {spawns_data2}")
print("\nDone. Now need to rebuild: mvn clean package -DskipTests")
