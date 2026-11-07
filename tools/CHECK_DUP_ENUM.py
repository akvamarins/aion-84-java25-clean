#!/usr/bin/env python3
import pathlib, re
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/global_types.xsd"
txt = p.read_text()
# count TribeClass section
# Show last 30 lines of TribeClass
m = re.search(r'<xs:simpleType name="TribeClass">.*?</xs:simpleType>', txt, flags=re.DOTALL)
if m:
    block = m.group(0)
    print(block[-2000:])
    # check duplicates
    vals = re.findall(r'<xs:enumeration value="([^"]+)"', block)
    from collections import Counter
    dup = [k for k,v in Counter(vals).items() if v>1]
    print("\nDuplicates in TribeClass:", dup)

q = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/npcs/npcs.xsd"
qt = q.read_text()
mm = re.search(r'<xs:simpleType name="NpcTemplateType">.*?</xs:simpleType>', qt, flags=re.DOTALL)
if mm:
    block = mm.group(0)
    print("\n--- NpcTemplateType block ---")
    print(block)
    vals = re.findall(r'<xs:enumeration value="([^"]+)"', block)
    from collections import Counter
    dup = [k for k,v in Counter(vals).items() if v>1]
    print("Duplicates:", dup)
