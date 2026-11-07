# Полный переход на 8.4 Retail - Статус проверки

## Что есть сейчас

### Клиент в ~/Downloads/
- aion/ - 7 папок, Data/ - 10 подпапок (BM, Animations и т.д.) - НЕПОЛНАЯ распаковка
- aion.rar - 46.69 ГБ - полный клиент 8.4
- aion_extracted/ - 3172 файла вытащено простым распаковщиком
  - Содержит: BGM, IDAphsar, LDF, Teleport DDS, геометрию
  - НЕ содержит: skill_data.xml, item_data.xml, npc_data.xml (зашифрованы)

### Сервер Aion8.4-Clean
- AL-Game/data/static_data/ - 97 папок, уже 8.4 ретейл:
  - 159522 предмета, 17839 скиллов, 106670 нпс, 12654 квеста
- geo/models/ - 309 .cga моделей, но нет models.mesh (1.2GB) и meshs_full.geo (1.6GB)
- RETAIL_TODO.md - список критичных фиксов

## Что нужно для 8.4 по ретейлу

1. **Дешифровка PAKов 8.4**
   Система в 8.4 использует авто-детект таблицы дешифровки:
   - Пробует все DecryptTable, проверяет CRC и uncompressedSz
   - При совпадении применяет decrypt in-place

   Источник: beyond-aion/aion-geobuilder PakFile.java
   - setupDecryptTable() - авто-детект [4301003182397460879†L31-L33]
   - Валидация: size match + CRC match [4301003182397460879†L88-L92]
   - Применение: decryptTable.decrypt(data) in-place [4301003182397460879†L152-L166]

   Решение:
   ```bash
   git clone https://github.com/beyond-aion/aion-geobuilder.git
   cd aion-geobuilder
   mvn package
   java -jar target/geobuilder-*.jar ~/Downloads/aion -o ~/Aion8.4-Clean/geodata_tmp
   ```

2. **Геодата**
   - models.mesh 1.2GB из D:\AION Free-to-Play 7.9 (из Ецавы)
   - Сгенерить meshs_full.geo 1.6GB через GeoConvert.java
   - Включить: geodata.properties -> gameserver.geodata.enable = true

3. **База**
   - al_server_ls.sql (9KB) и al_server_gs.sql (309KB) из ~/Downloads/ - оригинал с аккаунтами vitok
   - Импорт в MariaDB

4. **Критичные фиксы из RETAIL_TODO.md**
   - Item 190080010 Lesser Minion Contract
   - Quest 15545, 19900
   - NPC Haml
   - Дубли в Sanctum

5. **Запуск**
   - ipconfig.xml уже правильный для 192.168.31.78
   - start_ls_mac.sh + start_gs_mac_intel.sh
   - version.dll пропатчен на Windows PC

## Скрипты которые я создал для тебя

- tools/extract_84_client.py - простой распаковщик (вытащил 3172 файла)
- tools/extract_keys_from_gamedll.py - поиск ключей в Game.dll
- tools/find_data.py - поиск xml в распакованном
- RETAIL_84_TRANSITION.sh - полный скрипт перехода

Запусти: chmod +x RETAIL_84_TRANSITION.sh && ./RETAIL_84_TRANSITION.sh
