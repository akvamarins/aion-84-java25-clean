@echo off
setlocal
set "LAUNCHER=%~dp0build\dist\start-chat.bat"
if not exist "%LAUNCHER%" goto build_missing
call "%LAUNCHER%"
exit /b %ERRORLEVEL%

:build_missing
echo Built ChatServer launcher is missing. Run build.bat first.
pause
exit /b 1
