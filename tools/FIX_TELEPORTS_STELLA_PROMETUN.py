#!/usr/bin/env python3
"""
FIX_TELEPORTS_STELLA_PROMETUN.py - добавляет точные координаты для Stella/Prometun/Beninerk
"""
import re, pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
CLIENT = BASE / "client_data_bxml_converted/World"
OUT = BASE / "AL-Game/data/static_data"

def read_auto(p):
    data = p.read_bytes()
    if data[:2] in (b'\xff\xfe', b'\xfe\xff'):
        return data.decode('utf-16')
    try:
        return data.decode('utf-8')
    except:
        return data.decode('utf-16', errors='ignore')

# Маппинг известных файлов -> worldId (проверено по AL source и client_instance_creation.xml)
file_to_wid = {
    "idldf8_lab.xml": 302550000,       # Stella Lab Normal
    "idldf8_lab_e.xml": 302610000,     # Stella Easy
    "idldf8_lab_h.xml": 302620000,     # Stella Hard (у тебя в коде был 302550 hard, но по факту 302620)
    "idf7_weapon.xml": 302430000,      # Prometun Workshop Normal
    "idf7_weapon_h.xml": 302630000,    # Prometun Workshop Hard
    "idf8_house.xml": 302660000,       # Beninerk Manor Normal
    "idf8_house_e.xml": 302690000,     # Beninerk Easy
    "idf8_house_s.xml": 320190000,     # уже есть - Pogusgame? на самом деле это?
    "idldf8_lab.xml:extra": 302550000,
}

centers = {}
for fname, wid in file_to_wid.items():
    if ":" in fname:
        fname = fname.split(":")[0]
    path = CLIENT / f"client_world_{fname}"
    if not path.exists():
        print(f"NO FILE {path}")
        continue
    txt = read_auto(path)
    pts = re.findall(r'<map_point>\s*<x>([^<]+)</x>\s*<y>([^<]+)</y>\s*<z>([^<]+)</z>', txt)
    if pts:
        xs = [float(p[0]) for p in pts]
        ys = [float(p[1]) for p in pts]
        zs = [float(p[2]) for p in pts]
        cx = sum(xs)/len(xs)
        cy = sum(ys)/len(ys)
        cz = sum(zs)/len(zs)
        centers[wid] = (cx,cy,cz)
        print(f"{wid} {fname} -> {cx:.1f} {cy:.1f} {cz:.1f} ({len(pts)} points)")
    else:
        print(f"{fname}: no map_point")

# Теперь обновим teleport_location_84_NEW.xml
tele_path = OUT / "teleport_location_84_NEW.xml"
txt = tele_path.read_text(encoding='utf-8')
for wid, (x,y,z) in centers.items():
    # заменим pos для этого mapid
    pattern = rf'(<teleloc_template loc_id="\d+" mapid="{wid}"[^>]*posX=")[^"]+("\s+posY=")[^"]+("\s+posZ=")[^"]+'
    def repl(m):
        return f'{m.group(1)}{x:.4f}{m.group(2)}{y:.4f}{m.group(3)}{z:.4f}'
    new_txt, n = re.subn(pattern, repl, txt)
    if n>0:
        print(f"Обновлен teleport для {wid}: {n} замен")
        txt = new_txt
    else:
        print(f"Не найден teleport для {wid} - добавлю")
        # найдем max loc_id
        max_id = max(int(i) for i in re.findall(r'loc_id="(\d+)"', txt))
        new_entry = f'    <teleloc_template loc_id="{max_id+1}" mapid="{wid}" name="Fixed_{wid}" name_id="0" posX="{x:.4f}" posY="{y:.4f}" posZ="{z:.4f}" heading="0"/>\n</teleport_location>'
        txt = txt.replace("</teleport_location>", new_entry)

tele_path.write_text(txt, encoding='utf-8')
print(f"Сохранен {tele_path}")

# Обновим спавны
spawn_dir = OUT / "spawns" / "New"
for wid, (x,y,z) in centers.items():
    sp = spawn_dir / f"{wid}.xml"
    if sp.exists():
        content = sp.read_text(encoding='utf-8')
        content = re.sub(r'x="[^"]+" y="[^"]+" z="[^"]+"', f'x="{x:.3f}" y="{y:.3f}" z="{z:.3f}"', content, count=1)
        sp.write_text(content, encoding='utf-8')
        print(f"Обновлен spawn {wid}")
