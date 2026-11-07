#!/usr/bin/env python3
import os, datetime, platform
log_path = os.path.expanduser("~/Documents/Aion780-Clean/terminal.log")
with open(log_path, "a", encoding="utf-8") as f:
    f.write(f"\n=== TEST LOG {datetime.datetime.now()} ===\n")
    f.write(f"Hostname: {platform.node()}\n")
    f.write(f"User: {os.getlogin() if hasattr(os, 'getlogin') else 'unknown'}\n")
    f.write(f"PWD: {os.getcwd()}\n")
    # Check quest_data
    quest_path = os.path.expanduser("~/Documents/Aion780-Clean/AL-Game/data/static_data/quest_data/quest_data.xml")
    if os.path.exists(quest_path):
        import re
        with open(quest_path, 'r', encoding='utf-8') as qf:
            content = qf.read(50000)
            m1 = re.search(r'<quest id="1001".*?count="(\d+)"', content, re.DOTALL)
            m2 = re.search(r'<quest id="1002".*?count="(\d+)"', content, re.DOTALL)
            f.write(f"1001 count: {m1.group(1) if m1 else 'not found'}\n")
            f.write(f"1002 count: {m2.group(1) if m2 else 'not found'}\n")
            # 1103 etc
            m3 = re.search(r'<quest id="1103".*?count="(\d+)"', content, re.DOTALL)
            m5 = re.search(r'<quest id="1105".*?count="(\d+)"', content, re.DOTALL)
            m8 = re.search(r'<quest id="1108".*?count="(\d+)"', content, re.DOTALL)
            f.write(f"1103 count: {m3.group(1) if m3 else 'not found'}\n")
            f.write(f"1105 count: {m5.group(1) if m5 else 'not found'}\n")
            f.write(f"1108 count: {m8.group(1) if m8 else 'not found'}\n")
    f.write("=== END TEST ===\n")
print("Test log written to ~/Documents/Aion780-Clean/terminal.log")
print(open(log_path, 'r', encoding='utf-8').read()[-500:])
