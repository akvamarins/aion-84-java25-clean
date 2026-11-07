#!/bin/bash
cd ~/Documents/Aion780-Clean
mkdir -p /tmp/aion_backup
mv *.py *.sh ag_tree.json 2>/dev/null /tmp/aion_backup/
ls -lh /tmp/aion_backup/ | head -20
echo "Remaining files in root:"
ls | wc -l
