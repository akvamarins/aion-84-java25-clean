#!/usr/bin/env python3
import pathlib, subprocess, os
root = pathlib.Path.home() / "Documents"
# Clone beyond-aion
target = root / "Aion84-Java21-Beyond"
if target.exists():
    print(f"{target} already exists, removing old")
    import shutil
    shutil.rmtree(target)

print("Cloning beyond-aion/aion-server...")
subprocess.run(["git", "clone", "https://github.com/beyond-aion/aion-server.git", str(target)], check=True)
print("Cloned")

# Downgrade pom to Java 21 (in case it's 25)
pom = target / "pom.xml"
txt = pom.read_text()
print("Original pom java version snippet:", txt[txt.find("<maven.compiler"):txt.find("<maven.compiler")+500][:500])
# Replace java version 25 -> 21 if needed
txt = txt.replace("<maven.compiler.release>25</maven.compiler.release>", "<maven.compiler.release>21</maven.compiler.release>")
txt = txt.replace("<java.version>25</java.version>", "<java.version>21</java.version>")
pom.write_text(txt)
print("Patched pom to Java 21")

# List structure
print("\nStructure:")
for f in target.iterdir():
    print(f.name)
