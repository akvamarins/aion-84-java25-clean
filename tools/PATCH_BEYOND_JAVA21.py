#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion84-Beyond-akvamarins/commons/src/com/aionemu/commons/utils/info/VersionInfo.java"
txt = p.read_text()
txt = txt.replace("(_, second) -> second", "(first, second) -> second")
p.write_text(txt)
print("Patched VersionInfo.java")

# Also patch pom to ensure java 21
pom = pathlib.Path.home() / "Documents/Aion84-Beyond-akvamarins/pom.xml"
pt = pom.read_text()
if "4.8-SNAPSHOT" in pt:
    pt = pt.replace("<version>4.8-SNAPSHOT</version>", "<version>8.4-JAVA21-SNAPSHOT</version>")
    pt = pt.replace("<artifactId>aion-server</artifactId>", "<artifactId>aion-84-beyond-clean</artifactId>")
    pom.write_text(pt)
    print("Patched pom version to 8.4")
