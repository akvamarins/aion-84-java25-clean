@echo off
REM SaYberAioN 7.9 - Connect Windows Client to Mac Server 192.168.31.78
REM IP MacBook Pro: 192.168.31.78

set MAC_IP=192.168.31.78
set CLIENT_PATH=AION Free-to-Play

echo ============================================
echo SaYberAioN 7.9 - Connecting to Mac Server
echo Server IP: %MAC_IP%:2106
echo ============================================
echo.

REM Для 7.9 Retail 64-bit клиент
"%CLIENT_PATH%\bin64\aion.bin" -ip:%MAC_IP% -port:2106 -cc:2 -lang:enu -noauthgg -noweb -st -ch -lang:enu -devel

pause
