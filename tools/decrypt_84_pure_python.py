#!/usr/bin/env python3
"""
Pure Python 8.4 PAK decryptor for Intel Mac без brew/wine
Ищет таблицы дешифровки в Game.dll и пробует расшифровать паки
"""
import os, re, struct, zlib, glob
from pathlib import Path

CLIENT = Path.home() / "Downloads/aion"
OUT = Path.home() / "Downloads/aion_extracted_server_pure"
GAME_DLL = CLIENT / "bin64/Game.dll"
if not GAME_DLL.exists():
    GAME_DLL = Path.home() / "Downloads/Game.dll"

print(f"Game.dll: {GAME_DLL} exists={GAME_DLL.exists()}")

def le32(b,p):
    return b[p] | (b[p+1]<<8) | (b[p+2]<<16) | (b[p+3]<<24)

def is_permutation_256(data):
    return len(data)==256 and len(set(data))==256

def find_tables_in_dll(dll_path):
    data = open(dll_path,'rb').read()
    tables=[]
    # ищем 256-байтные перестановки 0-255
    # Сканируем с шагом 1, проверяем энтропию
    print(f"Сканирую {len(data)} байт на таблицы...")
    for i in range(0, len(data)-256, 1):
        chunk = data[i:i+256]
        # быстрая проверка - сумма байтов должна быть 32640 (0+...+255)
        if len(set(chunk))==256:
            # проверяем что это действительно перестановка 0-255
            if sum(chunk)==32640:
                tables.append((i, chunk))
                if len(tables) % 100 == 0:
                    print(f"  Найдено {len(tables)} таблиц на offset {i}")
        # чтобы не было слишком долго - проверяем каждые 16 байт, но детально каждые 1 для первых 5МБ где обычно таблицы
        if i>10_000_000 and i % 16 !=0:
            continue
    print(f"Всего таблиц-перестановок: {len(tables)}")
    return tables

def decrypt_data(data, table):
    # table - 256 байт, дешифровка: data[i] = table[data[i]]
    # или обратная? Пробуем оба варианта
    # Вариант 1: прямое применение
    out1 = bytes(table[b] for b in data)
    # Вариант 2: обратная таблица
    inv = [0]*256
    for idx,val in enumerate(table):
        inv[val]=idx
    out2 = bytes(inv[b] for b in data)
    return out1, out2

def try_inflate(data):
    for nowrap in (True, False):
        try:
            d = zlib.decompressobj(-15 if nowrap else 15)
            out = d.decompress(data)
            # пробуем доinflate остаток
            out += d.flush()
            if len(out)>10:
                return out
        except:
            pass
    # если не сжато - возвращаем как есть если похоже на xml
    if data[:5].lower().startswith(b'<?xml') or data[:1]==b'<' or b'<items' in data[:100].lower():
        return data
    return None

def test_pak_with_tables(pak_path, tables):
    print(f"\n=== Тестирую {pak_path} ===")
    b = open(pak_path,'rb').read()
    # найдем первый файл в паке
    pos=0
    while pos+30 <= len(b):
        if b[pos]==0xAF and b[pos+1]==0xB4 and b[pos+2]==0xFC and b[pos+3]==0xFB:
            csize=le32(b,pos+18)
            usize=le32(b,pos+22)
            nlen=le32(b,pos+26)
            if nlen>0 and nlen<300 and pos+30+nlen+csize <= len(b):
                name=b[pos+30:pos+30+nlen].decode('utf-8', errors='ignore')
                dstart=pos+30+nlen
                comp_data=b[dstart:dstart+csize]
                print(f"  Первый файл: {name} csize={csize} usize={usize}")
                # пробуем каждую таблицу
                for tidx, (off, table) in enumerate(tables[:200]):  # пробуем первые 200 таблиц
                    out1,out2 = decrypt_data(comp_data, table)
                    for dec in (out1,out2):
                        inflated = try_inflate(dec)
                        if inflated and (inflated[:5].lower().startswith(b'<?xml') or b'<skill' in inflated[:200].lower() or b'<item' in inflated[:200].lower() or b'<?xml' in inflated[:100]):
                            print(f"  УСПЕХ! Таблица #{tidx} offset 0x{off:X} расшифровала {name}")
                            print(f"  Начало: {inflated[:100]}")
                            return table, name, inflated
                print("  Не удалось расшифровать первый файл этими таблицами")
                return None
        pos+=1
    print("  Не найден заголовок PAK")
    return None

if not GAME_DLL.exists():
    print("Game.dll не найден, ищу таблицы в другом месте...")
    tables=[]
else:
    tables=find_tables_in_dll(GAME_DLL)

# ищем паки с серверными данными
pak_candidates = list((CLIENT / "Data").rglob("*.pak"))
# фильтруем те что могут содержать итемы/скиллы
for pak in pak_candidates:
    if "item" in pak.name.lower() or "skill" in pak.name.lower() or "npc" in pak.name.lower():
        print(f"Кандидат: {pak}")

# тестируем первый пак Items.pak если есть
test_paks = [p for p in pak_candidates if "Items" in p.name or "items" in p.name.lower()]
if not test_paks:
    test_paks = pak_candidates[:3]

for pak in test_paks[:2]:
    if tables:
        result=test_pak_with_tables(pak, tables)
        if result:
            table,name,inflated=result
            # сохраняем таблицу
            out_table=OUT / "found_table.bin"
            out_table.parent.mkdir(parents=True, exist_ok=True)
            open(out_table,'wb').write(bytes(table))
            print(f"Таблица сохранена в {out_table}")
            break
    else:
        print(f"Нет таблиц, пробую без дешифровки для {pak}")

print("\nГотово. Если таблицы не найдены - используй pak2zip.exe на Windows PC, это 100% рабочий путь.")
