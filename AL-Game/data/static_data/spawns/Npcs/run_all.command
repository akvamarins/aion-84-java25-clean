#!/bin/bash
cd "/Users/viktorszvirblis/Documents/Aion780-Clean/AL-Game/data/static_data/spawns/Npcs"
chmod +x extract_dup.sh lakrum_dup_check.py
./extract_dup.sh
echo "---Running Python detailed check---"
python3 lakrum_dup_check.py
echo "Reports generated:"
ls -lh *report*.txt
cat lakrum_duplicates_report.txt
echo "Press Enter to close"
read
