@echo off
REM SaYberAioN 7.9 - Connect Windows Client to Mac Server
REM Замени MAC_IP на IP твоего MacBook Pro (например 192.168.1.50)
REM Узнать IP Мака: на Маке в Терминале набери: ipconfig getifaddr en0

set MAC_IP=192.168.1.50
set CLIENT_PATH=AION Free-to-Play

echo Connecting to Mac Server at %MAC_IP%:2106
echo.

REM Для 7.9 Retail 64-bit клиент
"%CLIENT_PATH%\bin64\aion.bin" -ip:%MAC_IP% -port:2106 -cc:2 -lang:enu -noauthgg -noweb -st -ch -lang:enu

REM Если не заведется, попробуй второй вариант:
REM start %CLIENT_PATH%\bin64\Aion.bin -ip:%MAC_IP% -port:2106 -cc:2 -lang:enu -noweb

pause
