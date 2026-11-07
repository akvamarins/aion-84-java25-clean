# SaYberAioN - Aion 8.4 Clean Retail

Base: AionLightning + AionGerman-Core
Patch: 8.4 / 7.9 EU Retail Clean + Custom
Java: Temurin 25 (Java 25.0.5)
Author: xsayberx
Date: 2026-11-06

> No stubs. Retail 1:1 where possible. If a value is `0` / empty it means "no data", not a walker / AI / tribe.

## Quick Start

```bash
cd AL-Game
mvn clean package -DskipTests
rm -f cache/static_data.xml cache/static_data.xml.properties
cd ~/Documents/Aion8.4-Clean/AL-Game && ./StartGS_Java25_Mac.sh
```

Verify after start:

```bash
grep "walker_id" AL-Game/log/warn.log || echo "no walker WARN"
# expected: no walker WARN
```

Expected log after clean start:

```
StaticData loaded in 38 seconds.
GameServer started in 67-68 seconds.
[SpawnEngine] Loaded totally 113314 NpcSpawns on 31 Maps
[DataManager] Loaded 1566 walker routes
[DataManager] Loaded 12 walker group variants
[AIEngine] No missing AI - all handlers loaded! DECLARATION: OK
[AIEngine] Loaded 151 ai handlers.
```

## Fixes 2026-11-06 - walker_id WARN + Npc Walker / Tribe

### Problem

On every start, 10x:

```
[XML Validation] unexpected element (uri:"", local:"walker_id"). Expected elements are (none)
at line:1257 col:244865246 ...
```

Root cause was not cache and not `SpawnModel`. It was a generator stub:

```xml
<spawn npc_id="831331" x="..." y="..." z="..." h="0" static="true">
    <ai><walker_id>0</walker_id></ai>
</spawn>
```

`walker_id` inside `<ai>` + `walker_id = 0` ("no route").

`SpawnAi.java` had no field for `<walker_id>` as element, only `name` attribute + `anyAttribute`.
JAXB therefore treated `<ai>` as having no children -> `Expected (none)`.

And `static_data.xml` merges spawns recursively:

```xml
<spawns>
    <import file="spawns" skipRoot="true"/>
</spawns>
```

So both `spawns/*.xml` and `spawns/New/*.xml` were merged. Stub existed in both.

### Fix 1 - Remove stub from 30 files

Removed `<ai><walker_id>0</walker_id></ai>` where `walker_id = 0` (no route, static NPC 831331 should take AI from `npc_template`).

- `AL-Game/data/static_data/spawns/*.xml` - 15 files: 302880000, 301120000, 320190000, 302660000, 302770000, 302860000, 302630000, 302870000, 301650000, 320162000, 302780000, 301310000, 302350000, 302690000, 302790000
- `AL-Game/data/static_data/spawns/New/*.xml` - same 15 names, copies of the same instances

Total: 30 files. Real `walker_id` (e.g. `VF_...`) in `spawns/Npcs/*.xml` was NOT touched.

Check no stub left:

```bash
grep -R "<ai><walker_id>0</walker_id></ai>" AL-Game/data/static_data/spawns --include="*.xml" || echo "stubov s 0 bolshe net"
```

### Fix 2 - `spawns.xsd` - `AiTemplate` is now explicit

File: `AL-Game/data/static_data/spawns/spawns.xsd`

Before:

```xml
<xs:complexType name="AiTemplate" mixed="true">
    <xs:sequence>
        <xs:any minOccurs="0" maxOccurs="unbounded" processContents="skip"/>
    </xs:sequence>
    <xs:attribute name="name" type="xs:string" use="optional"/>
</xs:complexType>
```

After:

```xml
<xs:complexType name="AiTemplate" mixed="true">
    <xs:choice minOccurs="0" maxOccurs="unbounded">
        <xs:element name="walker_id" type="xs:string"/>
        <xs:element name="walker_index" type="xs:int"/>
        <xs:element name="tribe" type="xs:string"/>
    </xs:choice>
    <xs:attribute name="name" type="xs:string" use="optional"/>
    <xs:attribute name="walker_id" type="xs:string" use="optional"/>
    <xs:attribute name="walker_index" type="xs:int" use="optional"/>
</xs:complexType>
```

Now a future retail `<ai><walker_id>VF_...</walker_id></ai>` with a real ID also validates.

### Fix 3 - `SpawnAi.java` - parse `walker_id` inside `<ai>`

File: `AL-Game/src/com/aionemu/gameserver/model/templates/spawns/SpawnAi.java`

Added:

```java
@XmlAttribute(name = "walker_id") private String walkerIdAttr;
@XmlElement(name = "walker_id") private String walkerIdElement;
@XmlElement(name = "walker_index") private Integer walkerIndex;

public String getWalkerId() {
    if (walkerIdElement != null && !walkerIdElement.isEmpty() && !walkerIdElement.equals("0")) return walkerIdElement;
    if (walkerIdAttr != null && !walkerIdAttr.isEmpty() && !walkerIdAttr.equals("0")) return walkerIdAttr;
    return null;
}
```

`walker_id = "0"` is treated as `null` (no walker).

### Fix 4 - `Spawn.java` - `getWalkerId()` from `<ai>` + ignore `"0"`

File: `AL-Game/src/com/aionemu/gameserver/model/templates/spawns/Spawn.java`

- `getWalkerId()` now also checks `aiTemplates` (after `model` check) and returns `ai.getWalkerId()` if present.
- All branches (`walkerIdElement`, `walkerIdAttr`, `temporarySpawn`, `model`) now ignore `"0"`:

```java
if (walkerIdElement != null && !walkerIdElement.isEmpty() && !walkerIdElement.equals("0")) return walkerIdElement;
```

Propagation in `getSpawnSpotTemplates()` still copies spawn-level `walker_id` to spots without own `walker_id`.

### Fix 5 - `SpawnSpotTemplate.java` - `walker_id "0"` = null

File: `AL-Game/src/com/aionemu/gameserver/model/templates/spawns/SpawnSpotTemplate.java`

```java
public String getWalkerId() {
    if (walkerIdElement != null && !walkerIdElement.isEmpty() && !walkerIdElement.equals("0") && (walkerId == null || walkerId.isEmpty() || walkerId.equals("0"))) return walkerIdElement;
    if (walkerId != null && !walkerId.isEmpty() && !walkerId.equals("0")) return walkerId;
    return null;
}
```

### Fix 6 - `Npc.java` - `isFlag()`, `getTribe()`, `hasWalkRoutes()`

File: `AL-Game/src/com/aionemu/gameserver/model/gameobjects/Npc.java`

**`isFlag()` was always `false`:**

```java
// BEFORE - impossible, one type cannot be 3 types at once
return type == FLAG && type == MONSTER && type == RAID_MONSTER;

// AFTER
return getObjectTemplate().getNpcTemplateType() == NpcTemplateType.FLAG;
```

**`getTribe()` ignored spawn `<model tribe="...">` override:**

```java
public TribeClass getTribe() {
    TribeClass transformTribe = getTransformModel().getTribe();
    if (transformTribe != null) return transformTribe;
    // RETAIL 8.4: spawn-level <model tribe="..."> override
    if (getSpawn() != null && getSpawn().getModel() != null && getSpawn().getModel().getTribe() != null)
        return getSpawn().getModel().getTribe();
    return this.getObjectTemplate().getTribe();
}
```

**`hasWalkRoutes()` treated `"0"` as a real route:**

```java
// BEFORE
return getSpawn().getWalkerId() != null || (getSpawn().hasRandomWalk() && AIConfig.ACTIVE_NPC_MOVEMENT);

// AFTER
String wId = getSpawn().getWalkerId();
return (wId != null && !wId.isEmpty() && !wId.equals("0")) || (getSpawn().hasRandomWalk() && AIConfig.ACTIVE_NPC_MOVEMENT);
```

Without this, NPC with `walker_id="0"` was in `WALKING` state but never moved (WalkManager could not find `WalkerTemplate("0")`, `randomWalk == 0` -> `false`).

### Walker chain (verified, no stub)

```
Spawn.getWalkerId() -> SpawnGroup2 -> SpawnTemplate.getWalkerId()
-> Npc.hasWalkRoutes() -> WalkManager.startWalking()
-> DataManager.WALKER_DATA.getWalkerTemplate(walkerId) -> startRouteWalking()
```

- Cluster `pool >= 2` -> `WalkerFormator.processClusteredNpc()` -> `WalkerGroup.form()` (SQUARE / LINE)
- Single `pool < 2` -> normal `bringIntoWorld`, walk via `WalkManager`
- `retailAiName`: `Spawn.getRetailAiName()` -> `SpawnGroup2` -> `SpawnTemplate` -> `Npc` priority 1 (`<ai name="...">`), then `model.ai`, then `template.ai`

## Build / Run

```bash
# GameServer
cd AL-Game
mvn clean package -DskipTests
rm -f cache/static_data.xml cache/static_data.xml.properties
cd ~/Documents/Aion8.4-Clean/AL-Game && ./StartGS_Java25_Mac.sh

# LoginServer
cd ~/Documents/Aion8.4-Clean/AL-Login
# ./StartLS_... (see AL-Login scripts)
```

Important: run `./StartGS_Java25_Mac.sh` from inside `AL-Game`, not from `~`:

```bash
cd ~/Documents/Aion8.4-Clean/AL-Game && ./StartGS_Java25_Mac.sh
# NOT: ~/ % ./StartGS_Java25_Mac.sh -> zsh: no such file or directory
```

Script does:

```bash
JAVA_HOME=/Library/Java/JavaVirtualMachines/temurin-25.jdk/Contents/Home
$JAVA -Xms2048m -Xmx6144m -XX:+UseG1GC ... -cp "target/AL-Game-8.0-SNAPSHOT.jar:libs/*:../AL-Commons/target/AL-Commons-8.0-SNAPSHOT.jar" com.aionemu.gameserver.GameServer
```

## Legacy Fixes (7.8, kept for history)

- NPC Tursin Big Boss / low lvl mobs: HP 5000+ -> 943, Atk 200+ -> 44, Pdef 67 / Mdef 42 - retail
- Weapons 1-10 lvl: 3420 items, PHYSICAL_ATTACK 80-120 -> 18 + quality
- Armor 1-10 lvl: `187055001` / `187055002` pdef 450 -> 42
- Manastone / Godstone: checked, 0 inflated
- Dupe fixes: Trade / Mail / Warehouse / Enchant - DB transaction + item exist check
- Poeta: wings `187055001` attack 1200+264 -> 20, XP holiday rate fix, aggro is retail passive for Kerub / Brax
- Portals: Makarna / Narakkalli / Silentera / Kubrinerk entry/exit in `portal_loc.xml` + `portal_template2.xml`

## Files Changed 2026-11-06

| File | Change |
|---|---|
| `AL-Game/data/static_data/spawns/*.xml` (15) | remove `<ai><walker_id>0</walker_id></ai>` |
| `AL-Game/data/static_data/spawns/New/*.xml` (15) | remove same stub (copies) |
| `AL-Game/data/static_data/spawns/spawns.xsd` | `AiTemplate` explicit `walker_id` / `walker_index` / `tribe` |
| `AL-Game/src/.../spawns/SpawnAi.java` | parse `walker_id` element + attribute, ignore `"0"` |
| `AL-Game/src/.../spawns/Spawn.java` | `getWalkerId()` from `<ai>`, ignore `"0"` |
| `AL-Game/src/.../spawns/SpawnSpotTemplate.java` | `getWalkerId()` ignore `"0"` |
| `AL-Game/src/.../gameobjects/Npc.java` | `isFlag()` fix, `getTribe()` model override, `hasWalkRoutes()` ignore `"0"` |

## Remaining Known WARN (not walker)

- `[QuestEngine] Duplicate quest: 80575, 80578, 50148, 51148, 80975...` - quest duplicates, separate topic
- `javolution: Unevenly distributed hash code - Degraded Performance` - javolution, harmless
- `[AbyssCore] Geo not found (na_ab_lmark_col_01a.mesh)` - no geo, safe mode
