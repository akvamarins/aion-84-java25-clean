#!/bin/bash
# Авто-лог терминала для Meta AI
# Все что ты пишешь в терминале будет улетать в ~/Documents/Aion780-Clean/terminal.log и я его вижу

LOGFILE="$HOME/Documents/Aion780-Clean/terminal.log"
mkdir -p "$(dirname "$LOGFILE")"
echo "=== LOG START $(date) ===" >> "$LOGFILE"

# Функция для логирования команд
log_and_run() {
    echo "" >> "$LOGFILE"
    echo "$ $@" >> "$LOGFILE"
    "$@" 2>&1 | tee -a "$LOGFILE"
    echo "--- exit code: ${PIPESTATUS[0]} ---" >> "$LOGFILE"
}

# Экспорт для удобства
export LOGFILE
echo "Лог файл: $LOGFILE"
echo "Теперь просто делай: log_and_run <команда>"
echo "Или включи авто-лог для всей сессии:"
echo "exec > >(tee -a ~/Documents/Aion780-Clean/terminal.log) 2>&1"
echo ""
echo "Я читаю этот файл через свой доступ к Documents/Aion780-Clean"
