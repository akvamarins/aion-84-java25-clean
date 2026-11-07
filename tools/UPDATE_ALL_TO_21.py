#!/usr/bin/env python3
import pathlib
for pom in pathlib.Path.home().glob("Documents/Aion8.4-Clean/**/pom.xml"):
    txt = pom.read_text(errors='ignore')
    if "<source>17</source>" in txt:
        new_txt = txt.replace("<source>17</source>", "<source>21</source>").replace("<target>17</target>", "<target>21</target>")
        pom.write_text(new_txt, encoding='utf-8')
        print(f"Updated {pom} 17->21")

# Update ScriptCompilerImpl to Java 21
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Commons/src/com/aionemu/commons/scripting/impl/javacompiler/ScriptCompilerImpl.java"
txt = p.read_text(errors='ignore')
txt = txt.replace("JDK 17", "JDK 21").replace("Java 17", "Java 21").replace("JDK (17)", "JDK (21)")
if "21" not in txt or "17" in txt:
    # Ensure it mentions 21
    txt = txt.replace("17", "21")
    p.write_text(txt, encoding='utf-8')
    print(f"Updated ScriptCompilerImpl to 21")
