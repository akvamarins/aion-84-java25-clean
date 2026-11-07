from pathlib import Path
base = Path.home() / "[STRIPPED 76 bytes]"
# search all for onKillEvent
for p in base.rglob("*.java"):
    txt = p.read_text(errors='ignore')
    if "onKillEvent" in txt and "poeta" not in str(p).lower():
        # print file and snippet
        import re
        snippet = re.search(r"onKillEvent.*?defaultOnKillEvent.*?\n", txt, re.DOTALL)
        if snippet:
            print(p.name, snippet.group(0)[:500])
            break
# also search for defaultOnKillEvent usage in whole AL-Game
for p in (Path.home() / "[STRIPPED 35 bytes]").rglob("*.java"):
    if "defaultOnKillEvent" in p.read_text(errors='ignore'):
        print("Found in src:", p)
        break
