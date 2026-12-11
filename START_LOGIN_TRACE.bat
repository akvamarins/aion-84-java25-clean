@echo off
setlocal
set "JAVA_TOOL_OPTIONS=-Daion.login.packetTrace=true"
echo LoginServer packet trace enabled for this run.
echo Packet bytes are encrypted; keep the local trace file private.
call "%~dp0START_LOGIN_SERVER.bat"
exit /b %ERRORLEVEL%
