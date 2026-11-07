from pathlib import Path
import re

base = Path.home() / "Documents/Aion780-Clean"
print("=== Upgrade to Java 21 + 8.4 prep ===")

# 1. Find all pom.xml
poms = list(base.rglob("pom.xml"))
print(f"Found {len(poms)} pom.xml")
for pom in poms:
    if "_TRASH" in str(pom):
        continue
    try:
        txt = pom.read_text(encoding='utf-8', errors='ignore')
        orig = txt
        # Update java version
        txt = re.sub(r"<source>1\.8</source>", "<source>21</source>", txt)
        txt = re.sub(r"<target>1\.8</target>", "<target>21</target>", txt)
        txt = re.sub(r"<source>8</source>", "<source>21</source>", txt)
        txt = re.sub(r"<target>8</target>", "<target>21</target>", txt)
        txt = re.sub(r"<java.version>1\.8</java.version>", "<java.version>21</java.version>", txt)
        txt = re.sub(r"<maven.compiler.source>.*?</maven.compiler.source>", "<maven.compiler.source>21</maven.compiler.source>", txt)
        txt = re.sub(r"<maven.compiler.target>.*?</maven.compiler.target>", "<maven.compiler.target>21</maven.compiler.target>", txt)
        # If contains compiler plugin without version, add
        if "<maven.compiler.source>" not in txt and "<artifactId>maven-compiler-plugin</artifactId>" in txt:
            txt = txt.replace("<configuration>", "<configuration>\n                    <source>21</source>\n                    <target>21</target>", 1)
        
        if txt != orig:
            pom.write_text(txt, encoding='utf-8')
            print(f"Updated {pom.relative_to(base)}")
    except Exception as e:
        print(f"Skip {pom}: {e}")

# 2. Create new start scripts
gs_mac = base / "start_gs_mac_intel.sh"
gs_mac.write_text("""#!/bin/bash
# Dev profile - MacBook Pro i9 2019 - Java 21 G1GC
cd "$(dirname "$0")/AL-Game"
java -Xms2G -Xmx4G \\
  -XX:+UseG1GC \\
  -XX:MaxGCPauseMillis=100 \\
  -XX:+UseStringDeduplication \\
  -XX:ParallelGCThreads=4 \\
  -XX:ConcGCThreads=2 \\
  -Dfile.encoding=UTF-8 \\
  -jar target/AL-Game-*.jar 2>&1 | tee ../logs/gs_mac.log
""", encoding='utf-8')

gs_prod = base / "start_gs_prod_java21.sh"
gs_prod.write_text("""#!/bin/bash
# Prod profile - Linux 32GB+ - Java 21 ZGC Generational - for 8.4 online
cd "$(dirname "$0")/AL-Game"
java -Xms8G -Xmx16G \\
  -XX:+UseZGC \\
  -XX:+ZGenerational \\
  -XX:+UseStringDeduplication \\
  -XX:+AlwaysPreTouch \\
  -XX:ZAllocationSpikeTolerance=5 \\
  -Dfile.encoding=UTF-8 \\
  -jar target/AL-Game-*.jar 2>&1 | tee ../logs/gs_prod.log
""", encoding='utf-8')

ls_mac = base / "start_ls_mac.sh"
ls_mac.write_text("""#!/bin/bash
cd "$(dirname "$0")/AL-Login"
java -Xms512m -Xmx1G -XX:+UseG1GC -jar target/AL-Login-*.jar
""", encoding='utf-8')

print("Created start_gs_mac_intel.sh, start_gs_prod_java21.sh, start_ls_mac.sh")

# 3. Prepare PlayerClass.java stub for PAINTER 8.4
player_class_path = None
for p in base.rglob("PlayerClass.java"):
    if "model" in str(p).lower():
        player_class_path = p
        break

if player_class_path:
    txt = player_class_path.read_text(errors='ignore')
    print(f"Found PlayerClass at {player_class_path.relative_to(base)}")
    if "PAINTER" not in txt:
        print("PAINTER missing - need to add for 8.4")
        # show current
        print(txt[:1000])
    else:
        print("PAINTER already exists")
else:
    print("PlayerClass.java not found - searching...")
    for p in base.rglob("*.java"):
        if "enum PlayerClass" in p.read_text(errors='ignore')[:5000]:
            print(f"Found enum at {p}")

# 4. Make logs dir
(base / "logs").mkdir(exist_ok=True)

print("\n=== Done Java 21 prep ===")
print("Next: install Java 21 on Mac: brew install openjdk@21")
print("Then: mvn clean package -DskipTests")
