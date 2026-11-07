# Sayber Aion 7.9 - Retail без заглушек - TODO

## Критично (без этого квесты красные)
- [ ] Item 190080010 Lesser Minion Contract - отсутствует в item_etc_templates.xml -> добавить
- [ ] Quest 15545 Precious Ally Minion - заглушка, переделать на retail (убрать проверку 19900, расы, добавить give item)
- [ ] Quest 19900 New Companions Minions - проверить retail условия
- [ ] NPC Haml - отсутствует в npc_templates.xml (искали grep -i haml - пусто) -> добавить кастом из Ецавы
- [ ] Sanctum spawn 110010000_Sanctum.xml - был дубль 203725 Leah x2 на одной точке 1392 1512 - пофиксили (теперь 1)
- [ ] Миньоны 836073 Jowyn, 838071 Samis, 836120-836123 Kerubar - проверили, теперь разнесены

## Телепорты
- [ ] Кастомные телепортеры с одинаковым id - в чистом файле дублей нет, но в Ецаве были - проверить в Ецаве
- [ ] npc_teleporter.xml - проверить дубли npc_id (пока чисто)

## Гео / Вода
- [ ] models.mesh 1.2GB из D:\AION Free-to-Play 7.9 - привезти из Ецавы
- [ ] Сгенерить meshs_full.geo (1.6GB) - без этого вода не показывается, стоит NO_GEO
- [ ] Включить geodata.properties: gameserver.geodata.enable = true после импорта

## Сеть
- [x] ipconfig.xml default="192.168.31.78" для локалки
- [x] gameservers mask='*' для LS-GS связи (было 192.168.31.78 - резало GS)
- [x] LS:9014 LISTEN + ESTABLISHED, LS:2106 LISTEN - работает
- [ ] Для инета: белый IP + проброс 2106,7777,9014 или Tailscale 100.x

## База
- [ ] al_server_ls.sql оригинал 9KB из ~/Downloads - импортировать
- [ ] al_server_gs.sql оригинал 309KB из ~/Downloads - импортировать (сейчас 65KB clean)
- [ ] GM акк: INSERT INTO account_data (name,password,access_level) VALUES ('admin', SHA1('admin'), 3)

## Квесты с заглушками
- [ ] Посчитать сколько quest файлов с заглушками в quest_script_data/ (сейчас 13 файлов по 1-3KB)
- [ ] Проверить quest_handlers minion/ - 7 файлов, нужны retail версии

Дата: 2026-10-31
IP Мака: 192.168.31.78
