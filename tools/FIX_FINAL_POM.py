#!/usr/bin/env python3
import pathlib, re
root = pathlib.Path.home() / "Documents" / "Aion84-JAVA25-Clean"
# Fix root
rp = root / "pom.xml"
txt = rp.read_text()
txt = txt.replace("aion-84-beyond-clean", "aion-84-java25-clean")
txt = txt.replace("8.4-JAVA21-SNAPSHOT", "8.4-JAVA25-SNAPSHOT")
txt = re.sub(r"<maven.compiler.release>.*?</maven.compiler.release>", "<maven.compiler.release>25</maven.compiler.release>", txt)
rp.write_text(txt)
print("Fixed root")

for sub in ["commons","game-server","login-server","chat-server"]:
    p = root / sub / "pom.xml"
    if not p.exists(): continue
    t = p.read_text()
    # replace parent artifact
    t = t.replace("aion-server", "aion-84-java25-clean")
    t = t.replace("aion-84-beyond-clean", "aion-84-java25-clean")
    t = re.sub(r"<version>4\.8-SNAPSHOT</version>", "<version>8.4-JAVA25-SNAPSHOT</version>", t)
    t = t.replace("8.4-JAVA21-SNAPSHOT", "8.4-JAVA25-SNAPSHOT")
    t = re.sub(r"<artifactId>aion-84-beyond-clean</artifactId>", "<artifactId>aion-84-java25-clean</artifactId>", t)
    # parent block
    # ensure parent version is 8.4-JAVA25-SNAPSHOT
    t = re.sub(r"<parent>.*?</parent>", "<parent>\n\t\t<groupId>com.aionemu</groupId>\n\t\t<artifactId>aion-84-java25-clean</artifactId>\n\t\t<version>8.4-JAVA25-SNAPSHOT</version>\n\t</parent>", t, flags=re.DOTALL)
    t = re.sub(r"<maven.compiler.release>.*?</maven.compiler.release>", "<maven.compiler.release>25</maven.compiler.release>", t)
    p.write_text(t)
    print(f"Fixed {sub}")
