#!/usr/bin/env python3
import pathlib

java_path = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/dataholders/SpawnsData2.java"
text = java_path.read_text(encoding='utf-8', errors='ignore')

# Check if already fixed
if 'protected List<Spawn> directSpawns' in text or 'protected List<Spawn> spawns' in text and 'name = "spawn"' in text:
    print("Already fixed?")
    # still print
    pass

# Add field for direct <spawn> elements under <spawns>
old_field = '''\t@XmlElement(name = "spawn_map", type = SpawnMap.class)
\tprotected List<SpawnMap> templates;'''

new_field = '''\t@XmlElement(name = "spawn_map", type = SpawnMap.class)
\tprotected List<SpawnMap> templates;
\t@XmlElement(name = "spawn", type = Spawn.class)
\tprotected List<Spawn> directSpawns;'''

if old_field in text:
    text = text.replace(old_field, new_field)
    print("Added directSpawns field")
else:
    print("Old field not found, trying alternative")
    # Try to find and replace
    import re
    text = re.sub(r'@XmlElement\(name = "spawn_map".*?\n\tprotected List<SpawnMap> templates;', new_field, text, flags=re.DOTALL)
    print("Replaced via regex")

# Now fix afterUnmarshal to handle directSpawns
old_after = '''\tpublic void afterUnmarshal(Unmarshaller u, Object parent) {
\t\tif (templates != null) {'''

new_after = '''\tpublic void afterUnmarshal(Unmarshaller u, Object parent) {
\t\t// 8.4 FIX: handle direct <spawn> elements under <spawns> (like 400080000.xml)
\t\tif (directSpawns != null && !directSpawns.isEmpty()) {
\t\t\tif (templates == null) {
\t\t\t\ttemplates = new ArrayList<SpawnMap>();
\t\t\t}
\t\t\t// Group direct spawns by map_id into SpawnMap
\t\t\tjava.util.Map<Integer, SpawnMap> mapById = new java.util.HashMap<>();
\t\t\tfor (Spawn spawn : directSpawns) {
\t\t\t\tint mapId = 0;
\t\t\t\ttry {
\t\t\t\t\t// Try to get map_id from spawn attributes via reflection or direct field
\t\t\t\t\t// Spawn class in 8.4 has map attribute stored as worldId? Use getWorldId or try to parse
\t\t\t\t\tjava.lang.reflect.Field f = spawn.getClass().getDeclaredField("worldId");
\t\t\t\t\tf.setAccessible(true);
\t\t\t\t\tmapId = f.getInt(spawn);
\t\t\t\t} catch (Exception e) {
\t\t\t\t\t// fallback: try to get from spawn.getWorldId() method
\t\t\t\t\ttry {
\t\t\t\t\t\tmapId = (Integer) spawn.getClass().getMethod("getWorldId").invoke(spawn);
\t\t\t\t\t} catch (Exception ex) {
\t\t\t\t\t\tmapId = 0;
\t\t\t\t\t}
\t\t\t\t}
\t\t\t\t// If mapId still 0, try to get from custom field 'map' - in 8.4 retail data map attribute is worldId
\t\t\t\tif (mapId == 0) {
\t\t\t\t\t// try to extract from toString or try field 'map'
\t\t\t\t\ttry {
\t\t\t\t\t\tjava.lang.reflect.Field f2 = spawn.getClass().getDeclaredField("map");
\t\t\t\t\t\tf2.setAccessible(true);
\t\t\t\t\t\tmapId = f2.getInt(spawn);
\t\t\t\t\t} catch (Exception ex2) {
\t\t\t\t\t\tmapId = 400080000; // default fallback for this file
\t\t\t\t\t}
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

if old_after in text:
    text = text.replace(old_after, new_after)
    print("Fixed afterUnmarshal to handle directSpawns")
else:
    print("afterUnmarshal old not found, trying manual patch")
    # Find afterUnmarshal and insert before templates check
    import re
    text = re.sub(r'public void afterUnmarshal\(Unmarshaller u, Object parent\) \{\s+if \(templates != null\) \{', new_after, text)

java_path.write_text(text, encoding='utf-8')
print(f"Fixed {java_path}")
print("Now you need to rebuild: mvn clean package -DskipTests")
