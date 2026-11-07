#!/usr/bin/env python3
import pathlib, re
root = pathlib.Path.home() / "Documents" / "Aion84-JAVA25-Clean"
for sub in ["commons","game-server","login-server","chat-server"]:
    p = root / sub / "pom.xml"
    if not p.exists(): continue
    txt = p.read_text()
    # parent artifactId
    txt = re.sub(r"<parent>.*?<artifactId>.*?</artifactId>", "<parent>\n\t\t<groupId>com.aionemu</groupId>\n\t\t<artifactId>aion-84-java25-clean</artifactId>", txt, flags=re.DOTALL)
    # version in parent
    txt = re.sub(r"<parent>\s*<groupId>com.aionemu</groupId>\s*<artifactId>aion-84-java25-clean</artifactId>\s*<version>.*?</version>", "<parent>\n\t\t<groupId>com.aionemu</groupId>\n\t\t<artifactId>aion-84-java25-clean</artifactId>\n\t\t<version>8.4-JAVA25-SNAPSHOT</version>", txt, flags=re.DOTALL)
    # also own version if present
    txt = txt.replace("<version>4.8-SNAPSHOT</version>", "<version>8.4-JAVA25-SNAPSHOT</version>")
    # compiler release
    txt = re.sub(r"<maven.compiler.release>.*?</maven.compiler.release>", "<maven.compiler.release>25</maven.compiler.release>", txt)
    p.write_text(txt)
    print(f"Fixed {sub}")

# root also ensure version
rp = root / "pom.xml"
rt = rp.read_text()
rt = rt.replace("4.8-SNAPSHOT","8.4-JAVA25-SNAPSHOT")
rt = rt.replace("<artifactId>aion-server</artifactId>","<artifactId>aion-84-java25-clean</artifactId>")
if "<maven.compiler.release>25" not in rt:
    rt = re.sub(r"<maven.compiler.release>.*?</maven.compiler.release>","<maven.compiler.release>25</maven.compiler.release>",rt)
rp.write_text(rt)
print("Root fixed")
