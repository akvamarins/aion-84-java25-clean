# Aion 8.4 database snapshot

`aion84-mariadb-2026-11-09.sql` is a MariaDB dump of the Docker databases `al_server_gs` and `al_server_ls` from 2026-11-09. It includes table data, triggers, routines, and events. The dump used `--lock-all-tables` for a consistent snapshot across InnoDB and MyISAM tables.

## Restore

From the repository root, import the dump into the running MariaDB container:

```sh
docker exec -i aion-mysql sh -lc \
  'mariadb -uroot -p"$MARIADB_ROOT_PASSWORD"' \
  < database_snapshots/aion84-mariadb-2026-11-09.sql
```

## Current Windows snapshot — 2026-11-24

aion84-mariadb-2026-11-24.sql was exported from the local MariaDB 10.11.7 instance. It contains the al_server_gs and al_server_ls databases, including data, triggers, routines, and events. The dump used --lock-all-tables for a consistent snapshot.

Restore into a local MariaDB instance with:
Get-Content database_snapshots/aion84-mariadb-2026-11-24.sql | mysql -uroot -p

This SQL snapshot is unencrypted; keep the repository private.
