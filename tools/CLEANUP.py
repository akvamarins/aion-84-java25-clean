#!/usr/bin/env python3
import pathlib, os
tools_dir = pathlib.Path.home() / "Documents/Aion8.4-Clean/tools"
# List files we created today that are temp
temp_patterns = ["FIND_", "CHECK_", "DUMP_", "VALIDATE_", "FIX_", "ADD_", "CREATE_", "AUDIT_", "READ_", "NEW_", "TOOL", "FIND"]
count=0
for p in tools_dir.glob("*.py"):
    # Keep important ones
    if p.name in ["CHECK_REAL_FORMAT.py", "REAL_84_MOBS.txt"]:
        continue
    # Delete temp audit/check scripts
    if any(pat in p.name for pat in ["CHECK_", "FIND_", "DUMP_", "VALIDATE_", "FIX_", "ADD_", "CREATE_", "AUDIT_", "READ_", "NEW_LS"]):
        try:
            p.unlink()
            count+=1
        except:
            pass
print(f"Deleted {count} temp files")
# List remaining
for p in sorted(tools_dir.glob("*.py")):
    print(p.name)
