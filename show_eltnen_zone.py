from pathlib import Path
f = Path.home() / "Documents" / "Aion780-Clean" / "AL-Game" / "data" / "static_data" / "zones" / "zones_210020000.xml"
txt = f.read_text(errors='ignore')
# find ELTNEN_FORTRESS block
import re
m = re.search(r'<!--.*?ELTNEN_FORTRESS.*?-->.*?<zone.*?ELTNEN_FORTRESS.*?</zone>', txt, re.DOTALL)
if m:
    print(m.group(0)[:2000])
else:
    # find lines containing ELTNEN_FORTRESS
    for i, line in enumerate(txt.splitlines(), 1):
        if "ELTNEN_FORTRESS" in line:
            # print context 5 lines before and after
            lines = txt.splitlines()
            start = max(0, i-6)
            end = min(len(lines), i+20)
            for j in range(start, end):
                print(f"{j+1}: {lines[j]}")
            print("---")
