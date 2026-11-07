#!/usr/bin/env python3
import pathlib, xml.etree.ElementTree as ET, re
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/data/static_data/static_data.xml"
txt = BASE.read_text(errors='ignore')
imports = re.findall(r'<import file="([^"]+)"', txt)
print(f"Imports: {len(imports)}")
for imp in imports:
    # resolve path
    # imp may be folder or file
    p = pathlib.Path.home() / f"Documents/Aion8.4-Clean/AL-Game/data/static_data/{imp}"
    # if folder, glob xml
    if p.is_dir():
        for f in p.glob("*.xml"):
            try:
                ET.parse(str(f))
            except Exception as e:
                print(f"BAD {imp}/{f.name}: {e}")
    else:
        # may be without .xml extension and skipRoot
        if not p.suffix:
            # try .xml
            p_xml = pathlib.Path(str(p)+".xml")
            if p_xml.exists():
                try:
                    ET.parse(str(p_xml))
                except Exception as e:
                    print(f"BAD {imp}.xml: {e}")
            else:
                # folder?
                folder = p
                if folder.is_dir():
                    for f in folder.glob("*.xml"):
                        try:
                            ET.parse(str(f))
                        except Exception as e:
                            print(f"BAD {imp}/{f.name}: {e}")
        else:
            if p.exists():
                try:
                    ET.parse(str(p))
                except Exception as e:
                    print(f"BAD {imp}: {e}")
            else:
                print(f"MISSING {imp}")

print("Done check")
