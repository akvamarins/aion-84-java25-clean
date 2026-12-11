@echo off
setlocal
set "DIST=%~dp0build\dist"
if not exist "%DIST%\start-login.bat" goto build_missing
if not exist "%DIST%\start-chat.bat" goto build_missing
if not exist "%DIST%\start-game.bat" goto build_missing

start "Aion LoginServer" cmd /k call "%DIST%\start-login.bat"
timeout /t 5 /nobreak >nul
start "Aion ChatServer" cmd /k call "%DIST%\start-chat.bat"
timeout /t 3 /nobreak >nul
start "Aion GameServer" cmd /k call "%DIST%\start-game.bat"
exit /b 0

:build_missing
echo Built server files are missing. Run build.bat first.
pause
exit /b 1
