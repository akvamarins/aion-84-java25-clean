# SaYberAioN 8.6

An Aion server based on AionLightning and AionGerman-Core. The build targets Windows x64, Java 25, and MariaDB. To play, use a compatible Aion 8.6 client.

## Setup

1. Install MariaDB and [restore the database](DB/RESTORE.md). Register the GameServer and configure the database connections before building.
2. Install the portable build tools from the repository root.

   ```bat
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File tools\install_portable_tools.ps1
   ```

3. Run `build.bat`. The server files and launch scripts appear in `build/dist`.
4. Run `START_ALL_SERVERS.bat`. To start individual services, use `START_LOGIN_SERVER.bat`, `START_CHAT_SERVER.bat`, or `START_GAME_SERVER.bat`. Before selecting Siel in the client, wait for `Gameserver #1 is now online.` in the LoginServer console. GameServer can take several minutes to load.

The installer verifies archive checksums and extracts the JDK and Maven to `portable-tools/jdk25` and `portable-tools/maven`. [Eclipse Temurin](https://adoptium.net/temurin/releases/?version=25) · [Apache Maven 3.9.9](https://archive.apache.org/dist/maven/maven-3/3.9.9/binaries/)

## Connection errors

- If account creation fails and the LoginServer log shows `Unknown column 'toll'`, apply the [database update](DB/RESTORE.md#update-an-existing-installation).
- If the client shows error (6) after selecting Siel, check `build/dist/AL-Login/log/console.log` for the GameServer registration and the result of `CM_PLAY`. If LoginServer accepts `CM_PLAY`, check the advertised GameServer address in the `Server list entry` log line and look for the incoming connection in `build/dist/AL-Game/log/console.log`.

The tested 8.6 client logs in at `127.0.0.1:2106` and needs the computer's non-loopback IPv4 address to connect to GameServer. For a local-only source build, set that address as the `default` in `AL-Game/config/network/ipconfig.xml` and as `gameserver.network.client.host` in `AL-Game/config/network/network.properties`. Set `gameserver.network.client.local_only = true` in the same properties file to restrict gameplay to clients on the same computer. Rebuild and wait for GameServer to register before logging in.

## Aion 8.6 changes

| Area | Changes |
| --- | --- |
| Login and character selection | Updated the connection protocol, server list, lobby-to-world transition, and handling of the client's map-load confirmation. |
| Elyos starting campaign | Fixed quest activation and progress updates in Poeta from `Pernos' Call` through `Haramel's Secret`, including Acting Royer's dialogue and quest markers. |
| Elim in Danger | Grey Worg markers follow the `Thin Flute of Elim` objective. The quest item is awarded only once. Daminu's chest selects rewards eligible for the character's class and race. |
| Inventory and equipment | Fixed item loading and updates, tooltip names, weapon display, and data for appearance, socketed stones, and equipment stats. |
| Combat and skills | Removed an unintended attack bonus applied by a movement-speed object in Poeta and fixed the bonus persisting after logout. Skill damage now follows the timing of the skill animation. |
| Pets, minions, and items | Fixed pet and minion state updates, the handling of summoning items, and related templates. |
| Teleports | Teleport packets carry the client's map ID. After a map change, the quickbar is restored once the client confirms loading. Exiting Haramel returns Elyos to Poeta and Asmodians to Ishalgen. |
| Database | A fresh schema dump for both databases is available for clean installs. Character appearance and ranking migrations are included for upgrades of existing databases. |

## Why Verteron is disabled

The tested Aion 8.6 client marks Verteron (`210030000`) as `Deleted=TRUE` in `WorldId.xml`. Attempts to load it left the client on the lobby screen. The server blocks teleports and roads into Verteron, skips its regular spawns, and moves characters from old saves to a usable bind point or their starting area.

The server retains 128 legacy Verteron quest records. The client sets the minimum level to 999 for 124 of them. The other four are event quests. The main Elyos campaign goes from Poeta through Haramel, back to Poeta for `Last Test`, and then to Sanctum for `Daeva Certification`.

## Verification

Verified the server build, MariaDB import, teleport packet format, Verteron entry restrictions, and server-side availability of the main campaign maps. A full campaign playthrough and complete coverage of pet and minion interactions remain to be tested in the client.

[License](LICENSE)
