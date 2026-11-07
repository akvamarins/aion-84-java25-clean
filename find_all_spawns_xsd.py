#!/usr/bin/env python3
import pathlib, os
base = pathlib.Path.home() / "Documents/Aion8.4-Clean"
for root, dirs, files in os.walk(base):
    if "spawns.xsd" in files:
        p = pathlib.Path(root) / "spawns.xsd"
        size = p.stat().st_size
        print(f"{p} size={size}")
        txt = p.read_text(errors='ignore')
        has_choice = "choice" in txt and "spawn_map" in txt and "spawn" in txt
        print(f"  has_choice_fix={has_choice}")
        # check SpawnsData2 snippet
        import re
        m = re.search(r'<xs:complexType name="SpawnsData2">.*?</xs:complexType>', txt, re.DOTALL)
        if m:
            snippet = m.group(0)
            # print first 400 chars
            print(f"  snippet: {snippet[:400].replace(chr(10),' ')}")
        print()
