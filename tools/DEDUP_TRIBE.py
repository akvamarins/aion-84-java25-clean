#!/usr/bin/env python3
import pathlib, re
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/model/TribeClass.java"
txt = p.read_text()
# Find all enum constants
# Extract the enum body between { and last }
m = re.search(r'public enum TribeClass \{(.+?)\n\}', txt, flags=re.DOTALL)
if not m:
    print("No match")
else:
    body = m.group(1)
    # Split by lines, extract names
    lines = body.splitlines()
    seen={}
    uniq_lines=[]
    for line in lines:
        # extract enum name: first word before ( or , or ;
        mm = re.search(r'^\s*([A-Z0-9_]+)', line)
        if mm:
            name = mm.group(1)
            if name not in seen:
                seen[name]=1
                uniq_lines.append(line)
            else:
                print(f"Duplicate {name} removed: {line}")
        else:
            # keep non-enum lines (comments, etc)
            uniq_lines.append(line)
    # Rebuild
    new_body = "\n".join(uniq_lines)
    new_txt = txt.replace(body, new_body)
    p.write_text(new_txt)
    print(f"Cleaned duplicates, {len(lines)} -> {len(uniq_lines)}")
    # Check FIELD_OBJECT
    if "FIELD_OBJECT," in new_txt:
        print("FIELD_OBJECT exists")
    else:
        print("FIELD_OBJECT missing still")
        # Add it
        new_txt2 = new_txt.replace("FIELD_OBJECT_ALL,", "FIELD_OBJECT_ALL,\n\tFIELD_OBJECT,")
        p.write_text(new_txt2)
        print("Added FIELD_OBJECT")
