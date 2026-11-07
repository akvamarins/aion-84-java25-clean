#!/usr/bin/env python3
import pathlib, re
root = pathlib.Path.home() / "Documents" / "Aion84-Beyond-akvamarins"
if not root.exists():
    root = pathlib.Path.home() / "Documents" / "Aion84-JAVA25-Beyond-Clean"
    if not root.exists():
        root = pathlib.Path.home() / "Documents" / "Aion84-Java21-Beyond"
print(f"Root: {root}")

# Patch root pom.xml
pom = root / "pom.xml"
txt = pom.read_text(encoding='utf-8')
txt = txt.replace('<artifactId>aion-server</artifactId>', '<artifactId>aion-84-java25-clean</artifactId>')
txt = txt.replace('<version>4.8-SNAPSHOT</version>', '<version>8.4-JAVA25-SNAPSHOT</version>')
txt = txt.replace('<maven.compiler.release>21</maven.compiler.release>', '<maven.compiler.release>25</maven.compiler.release>')
pom.write_text(txt, encoding='utf-8')
print("Patched root pom.xml -> 8.4-JAVA25, release 25")

# Patch commons VersionInfo rollback if needed
vi = root / "commons" / "src" / "com" / "aionemu" / "commons" / "utils" / "info" / "VersionInfo.java"
if vi.exists():
    t = vi.read_text()
    if "(first, second)" in t and "(_, second)" not in t:
        # keep as is for 25 it's fine either way, but revert to original beyond style for cleanliness (25 supports _)
        t = t.replace("(first, second) -> second", "(_, second) -> second")
        vi.write_text(t)
        print("Restored VersionInfo.java to use _ (Java25 style)")

# Ensure all module poms don't override release
for sub in ["commons", "game-server", "login-server", "chat-server"]:
    sp = root / sub / "pom.xml"
    if sp.exists():
        st = sp.read_text()
        if "<maven.compiler.release>" in st:
            st = re.sub(r"<maven.compiler.release>.*?</maven.compiler.release>", "<maven.compiler.release>25</maven.compiler.release>", st)
            sp.write_text(st)
            print(f"Patched {sub}/pom.xml to 25")

print("Done rename")
