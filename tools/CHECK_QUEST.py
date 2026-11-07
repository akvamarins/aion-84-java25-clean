#!/usr/bin/env python3
import pathlib
BASE = pathlib.Path.home() / "Documents/Aion8.4-Clean"
client_q = BASE / "client_data_full_all/Quest/quest.xml"
server_q = BASE / "AL-Game/data/static_data/quest_data/quest_data.xml"

def read_head(p, n=2000):
    data = p.read_bytes()[:n]
    try:
        return data.decode('utf-8', errors='ignore')
    except:
        return data.decode('utf-16', errors='ignore')

print("CLIENT quest.xml head:")
print(read_head(client_q, 3000))
print("\n\nSERVER quest_data.xml head:")
print(read_head(server_q, 3000))
