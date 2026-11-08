# Aion 8.4 database snapshot

`aion84-mariadb-2026-11-09.sql.enc` is an encrypted MariaDB dump of the Docker databases `al_server_gs` and `al_server_ls` from 2026-11-09. It includes table data, triggers, routines, and events. The dump used `--lock-all-tables` for a consistent snapshot across InnoDB and MyISAM tables.

The SQL dump is encrypted with OpenSSL AES-256-CBC, PBKDF2-SHA256, and 600,000 iterations. The passphrase is intentionally not stored in this repository; keep it separately from the Git checkout.

## Restore

Install OpenSSL and MariaDB client tools on the restore machine. From the repository root, decrypt the snapshot, then import it into the MariaDB container:

```sh
openssl enc -d -aes-256-cbc -pbkdf2 -iter 600000 \
  -in database_snapshots/aion84-mariadb-2026-11-09.sql.enc \
  -out aion84-mariadb.sql

docker exec -i aion-mysql sh -lc \
  'mariadb -uroot -p"$MARIADB_ROOT_PASSWORD"' < aion84-mariadb.sql
rm aion84-mariadb.sql
```

OpenSSL will prompt for the snapshot passphrase. Preserve or transfer the passphrase securely; without it the encrypted snapshot cannot be restored.
