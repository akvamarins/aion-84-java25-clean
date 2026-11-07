#!/usr/bin/env python3
"""
Fix spawn files that have <spawn map="..."> directly under <spawns>
Convert them to <spawn_map map_id="..."><spawn ...></spawn_map>
"""
import pathlib, re
from collections import defaultdict

base = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/spawns"

for xml_path in base.rglob("*.xml"):
    if xml_path.name == "spawns.xsd":
        continue
    try:
        text = xml_path.read_text(encoding='utf-8', errors='ignore')
        if '<spawn_map' in text:
            # Already has spawn_map, skip unless it also has direct spawn with map attribute at root level
            # Check if there's <spawns> followed by <spawn map=
            if re.search(r'<spawns>\s*<spawn\s+map=', text):
                print(f"File has both spawn_map and direct spawn: {xml_path}")
                # Need to fix
                pass
            else:
                continue
        
        # Check for direct <spawn map="..."> under <spawns>
        if not re.search(r'<spawns>\s*<spawn\s+map=', text):
            continue
        
        print(f"Fixing {xml_path}")
        # Parse all <spawn map="X" ... /> entries
        spawns_by_map = defaultdict(list)
        # Find all spawn tags with map attribute
        pattern = r'<spawn\s+map="(\d+)"\s+([^>]*?)/>'
        # Also handle <spawn ...>...</spawn> but our files use self-closing
        matches = re.findall(r'<spawn\s+map="(\d+)"\s+([^>]*?)/>', text)
        for map_id, attrs in matches:
            # Reconstruct spawn without map attribute, keep other attrs
            # attrs contains npc_id, x, y, z, h etc
            # Create spawn tag without map
            spawn_tag = f'<spawn {attrs.strip()} />'
            spawns_by_map[map_id].append(spawn_tag)
        
        if not spawns_by_map:
            continue
        
        # Build new file
        new_lines = ['<?xml version="1.0" encoding="UTF-8"?>', '<spawns>']
        for map_id, spawn_list in spawns_by_map.items():
            new_lines.append(f'    <spawn_map map_id="{map_id}">')
            for s in spawn_list:
                new_lines.append(f'        {s}')
            new_lines.append('    </spawn_map>')
        new_lines.append('</spawns>')
        
        new_text = '\n'.join(new_lines)
        # Backup
        backup = xml_path.with_suffix('.xml.bak_direct')
        if not backup.exists():
            backup.write_text(text, encoding='utf-8')
        xml_path.write_text(new_text, encoding='utf-8')
        print(f"  -> Fixed {len(spawns_by_map)} maps, total {sum(len(v) for v in spawns_by_map.values())} spawns")
    except Exception as e:
        print(f"Error {xml_path}: {e}")

print("Done fixing direct spawn files")
