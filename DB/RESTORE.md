# Восстановление MariaDB

[Дамп от 11 декабря 2026](aion86-mariadb-clean-2026-12-11.sql) создан из актуальной рабочей схемы MariaDB 10.11.7. Он включает 108 таблиц в базах `al_server_gs` и `al_server_ls`. Импорт создаёт чистую базу для нового сервера. Игровые аккаунты, персонажи, пароли и локальные данные в публичный дамп не входят.

## Импорт

Запусти импорт из корня репозитория в `cmd.exe` от имени пользователя MariaDB с правом создавать базы. Используй отдельный экземпляр MariaDB или базы без таблиц.

```bat
mariadb -u root -p < DB\aion86-mariadb-clean-2026-12-11.sql
```

Если `mariadb.exe` отсутствует в `PATH`, укажи его полный путь. Дамп останавливается при конфликте имён таблиц и не удаляет существующие таблицы.

## Настройка подключения

Создай пользователя MariaDB с собственным паролем и зарегистрируй игровой сервер. В примере замени оба значения `REPLACE_…`.

```sql
CREATE USER 'aion_app'@'localhost' IDENTIFIED BY 'REPLACE_DB_PASSWORD';
GRANT ALL PRIVILEGES ON al_server_gs.* TO 'aion_app'@'localhost';
GRANT ALL PRIVILEGES ON al_server_ls.* TO 'aion_app'@'localhost';

INSERT INTO al_server_ls.gameservers (id, mask, password)
VALUES (1, '127.0.0.1', 'REPLACE_GS_PASSWORD');
```

- Укажи свои `database.user` и `database.password` в `AL-Game/config/network/database.properties` и `AL-Login/config/network/database.properties`.
- В `AL-Game/config/network/network.properties` оставь `gameserver.network.login.gsid = 1` и укажи значение из `gameservers.password` в `gameserver.network.login.password`. LoginServer и GameServer по умолчанию связываются через локальный интерфейс.
- Для игры из локальной сети укажи доступный клиенту адрес GameServer в `AL-Game/config/network/ipconfig.xml`.
- После настройки запусти `build.bat` и `START_ALL_SERVERS.bat`. При включённом `loginserver.accounts.autocreate` новый игровой аккаунт создаётся при первом входе.

К дампу не требуется применять SQL-миграции старых сборок. Переименование полей внешности и таблицы рейтинга уже включены в схему.
