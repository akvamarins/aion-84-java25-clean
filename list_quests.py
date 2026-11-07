from pathlib import Path
base = Path.home() / "[STRIPPED 70 bytes]"
files = list(base.glob("*.xml"))
print(f"Found {len(files)} xml files")
for f in sorted(files)[:20]:
    print(f.name)
# search for Poeta quests
import xml.etree.ElementTree as ET
for xml_file in files:
    try:
        text = xml_file.read_text(errors='ignore')
        if 'quest id="1001"' in text or 'quest id="1002"' in text:
            print(f"Found Poeta in {xml_file.name}")
    except:
        pass
