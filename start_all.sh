#!/bin/bash
# Запускает LS и GS в 2 разных окнах Терминала через Dock

echo "Запускаю Login Server..."
osascript -e 'tell application "Terminal" to do script "cd ~/Documents/Aion780-Clean/AL-Login; chmod +x StartLS_Java17_Mac.sh; ./StartLS_Java17_Mac.sh"'

sleep 3

echo "Запускаю Game Server..."
osascript -e 'tell application "Terminal" to do script "cd ~/Documents/Aion780-Clean/AL-Game; chmod +x StartGS_Java17_Mac.sh; ./StartGS_Java17_Mac.sh"'

echo "LS и GS запущены в 2 окнах Терминала"
