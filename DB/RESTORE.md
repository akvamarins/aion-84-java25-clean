# Restore MariaDB

The [December 11, 2026 dump](aion86-mariadb-clean-2026-12-11.sql) comes from the current MariaDB 10.11.7 schema. It contains 108 table definitions across `al_server_gs` and `al_server_ls` for a clean server installation. The public dump contains schema definitions only.

## Import

From the repository root, run the following command in `cmd.exe` as a MariaDB user with permission to create databases. Use a separate MariaDB instance or empty schemas.

```bat
mariadb -u root -p < DB\aion86-mariadb-clean-2026-12-11.sql
```

If `mariadb.exe` is outside `PATH`, use its full path. The import stops on a table-name conflict and preserves existing tables.

## Update an existing installation

If you imported an earlier dump and the LoginServer reports `Unknown column 'toll'` during account creation, run this statement as a MariaDB user with permission to alter the login database.

```sql
ALTER TABLE al_server_ls.account_data ADD COLUMN IF NOT EXISTS toll BIGINT NOT NULL DEFAULT 0;
```

The update preserves existing accounts, and the current dump includes the column.

## Configure connections

Create a MariaDB user with your own password and register the GameServer. Replace both `REPLACE_…` values in this example.

```sql
CREATE USER 'aion_app'@'localhost' IDENTIFIED BY 'REPLACE_DB_PASSWORD';
GRANT ALL PRIVILEGES ON al_server_gs.* TO 'aion_app'@'localhost';
GRANT ALL PRIVILEGES ON al_server_ls.* TO 'aion_app'@'localhost';

INSERT INTO al_server_ls.gameservers (id, mask, password)
VALUES (1, '127.0.0.1', 'REPLACE_GS_PASSWORD');
```

- Set `database.user` and `database.password` in both `AL-Game/config/network/database.properties` and `AL-Login/config/network/database.properties`.
- In `AL-Game/config/network/network.properties`, keep `gameserver.network.login.gsid = 1` and set `gameserver.network.login.password` to the value in `gameservers.password`. LoginServer and GameServer connect over the loopback interface by default.
- For LAN play, set a GameServer address reachable by the client in `AL-Game/config/network/ipconfig.xml`.
- After configuration, run `build.bat` and `START_ALL_SERVERS.bat`. If `loginserver.accounts.autocreate` is enabled, the server creates an account on its first login.

The dump already includes the character appearance field changes and ranking tables. Apply older SQL migrations only when upgrading a separate existing database.
