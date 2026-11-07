#!/usr/bin/env python3
import pathlib, re
for pom_path in pathlib.Path.home().glob("Documents/Aion8.4-Clean/**/pom.xml"):
    txt = pom_path.read_text(errors='ignore')
    # Replace java version 1.8 or 8 with 21
    orig = txt
    txt = re.sub(r'<source>1\.8</source>', '<source>21</source>', txt)
    txt = re.sub(r'<target>1\.8</target>', '<target>21</target>', txt)
    txt = re.sub(r'<source>8</source>', '<source>21</source>', txt)
    txt = re.sub(r'<target>8</target>', '<target>21</target>', txt)
    txt = re.sub(r'<java.version>1\.8</java.version>', '<java.version>21</java.version>', txt)
    txt = re.sub(r'<maven.compiler.source>1\.8</maven.compiler.source>', '<maven.compiler.source>21</maven.compiler.source>', txt)
    txt = re.sub(r'<maven.compiler.target>1\.8</maven.compiler.target>', '<maven.compiler.target>21</maven.compiler.target>', txt)
    txt = re.sub(r'<maven.compiler.source>8</maven.compiler.source>', '<maven.compiler.source>21</maven.compiler.source>', txt)
    txt = re.sub(r'<maven.compiler.target>8</maven.compiler.target>', '<maven.compiler.target>21</maven.compiler.target>', txt)
    if txt != orig:
        pom_path.write_text(txt, encoding='utf-8')
        print(f"Updated {pom_path}")

# Also check build.xml or other config
for prop_path in pathlib.Path.home().glob("Documents/Aion8.4-Clean/**/build.properties"):
    print(f"Found {prop_path}")
    print(prop_path.read_text()[:500])
