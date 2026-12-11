@echo off
setlocal
set "NO_PAUSE=0"
for %%A in (%*) do if /I "%%~A"=="nopause" set "NO_PAUSE=1"
set "JAVA_HOME=%~dp0portable-tools\jdk25"
set "MVN=%~dp0portable-tools\maven\bin\mvn.cmd"
set "PATH=%JAVA_HOME%\bin;%PATH%"
cd /d "%~dp0"

if not exist "%JAVA_HOME%\bin\javac.exe" (
  echo ERROR: JDK 25 was not found at "%JAVA_HOME%"
  if "%NO_PAUSE%"=="0" pause
  exit /b 1
)

echo === Java selected for Maven ===
"%JAVA_HOME%\bin\java.exe" -version
call "%MVN%" -version
if errorlevel 1 (
  echo ERROR: Maven could not start with JDK 25.
  if "%NO_PAUSE%"=="0" pause
  exit /b 1
)

echo === 1. Cleaning ===
rmdir /s /q build\dist 2>nul

echo === 2. Maven Build ===
call "%MVN%" clean install -DskipTests
if errorlevel 1 goto maven_build_failed

echo === 2b. Copy dependencies - ЭТО ФИКСИТ lib ===
call "%MVN%" dependency:copy-dependencies "-DoutputDirectory=%cd%\AL-Login\target\lib" -pl AL-Login -am -DskipTests -DincludeScope=runtime
if errorlevel 1 goto dependency_copy_failed
call "%MVN%" dependency:copy-dependencies "-DoutputDirectory=%cd%\AL-Game\target\lib" -pl AL-Game -am -DskipTests -DincludeScope=runtime
if errorlevel 1 goto dependency_copy_failed

echo === 2c. Build standalone Chat module ===
call "%MVN%" -f "%~dp0AL-Chat\pom.xml" clean package -DskipTests
if errorlevel 1 goto maven_build_failed
call "%MVN%" -f "%~dp0AL-Chat\pom.xml" dependency:copy-dependencies "-DoutputDirectory=%cd%\AL-Chat\target\lib" -DskipTests -DincludeScope=runtime
if errorlevel 1 goto dependency_copy_failed

echo === 3. Creating build/dist ===
mkdir build\dist\AL-Game\lib 2>nul
mkdir build\dist\AL-Login\lib 2>nul
mkdir build\dist\AL-Chat\lib 2>nul
mkdir build\dist\AL-Game\config 2>nul
mkdir build\dist\AL-Login\config 2>nul
mkdir build\dist\AL-Chat\config 2>nul

copy AL-Game\target\AL-Game-8.0-SNAPSHOT.jar build\dist\AL-Game\ /Y
copy AL-Login\target\AL-Login-8.0-SNAPSHOT.jar build\dist\AL-Login\ /Y
copy AL-Chat\target\AL-Chat-8.0-SNAPSHOT.jar build\dist\AL-Chat\ /Y
copy AL-Commons\target\AL-Commons-8.0-SNAPSHOT.jar build\dist\AL-Game\lib\ /Y
copy AL-Commons\target\AL-Commons-8.0-SNAPSHOT.jar build\dist\AL-Login\lib\ /Y
copy AL-Commons\target\AL-Commons-8.0-SNAPSHOT.jar build\dist\AL-Chat\lib\ /Y

xcopy /s /y /i AL-Game\target\lib\* build\dist\AL-Game\lib\
xcopy /s /y /i AL-Login\target\lib\* build\dist\AL-Login\lib\
xcopy /s /y /i AL-Chat\target\lib\* build\dist\AL-Chat\lib\

REM Копируем config/data если есть
if exist AL-Game\config xcopy /s /y /i AL-Game\config\* build\dist\AL-Game\config\
if exist AL-Game\data xcopy /s /y /i AL-Game\data\* build\dist\AL-Game\data\
if exist AL-Game\sql xcopy /s /y /i AL-Game\sql\* build\dist\AL-Game\sql\
if exist AL-Login\config xcopy /s /y /i AL-Login\config\* build\dist\AL-Login\config\
if exist AL-Login\data xcopy /s /y /i AL-Login\data\* build\dist\AL-Login\data\
if exist AL-Login\sql xcopy /s /y /i AL-Login\sql\* build\dist\AL-Login\sql\
if exist AL-Chat\config xcopy /s /y /i AL-Chat\config\* build\dist\AL-Chat\config\

REM Если config в корне (как в старых сборках)
if exist config xcopy /s /y /i config\* build\dist\AL-Game\config\ 2>nul
if exist data xcopy /s /y /i data\* build\dist\AL-Game\data\ 2>nul

echo @echo off> build\dist\start-login.bat
echo cd /d "%%~dp0AL-Login">> build\dist\start-login.bat
echo "%%~dp0..\..\portable-tools\jdk25\bin\java.exe" -Xms512m -Xmx1024m --add-opens=java.base/java.lang=ALL-UNNAMED --add-opens=java.base/java.util=ALL-UNNAMED --add-opens=java.base/java.lang.reflect=ALL-UNNAMED --add-opens=java.base/java.io=ALL-UNNAMED --add-opens=java.base/java.net=ALL-UNNAMED --add-opens=java.base/java.nio=ALL-UNNAMED --add-opens=java.base/java.security=ALL-UNNAMED --add-opens=java.base/java.sql=ALL-UNNAMED -cp "AL-Login-8.0-SNAPSHOT.jar;lib/*" com.aionemu.loginserver.LoginServer>> build\dist\start-login.bat
echo pause>> build\dist\start-login.bat

echo @echo off> build\dist\start-game.bat
echo setlocal>> build\dist\start-game.bat
echo cd /d "%%~dp0AL-Game">> build\dist\start-game.bat
echo :launch>> build\dist\start-game.bat
echo "%%~dp0..\..\portable-tools\jdk25\bin\java.exe" -Xms2048m -Xmx6144m -XX:+UseG1GC -XX:+UseStringDeduplication --add-opens=java.base/java.lang=ALL-UNNAMED --add-opens=java.base/java.util=ALL-UNNAMED --add-opens=java.base/java.lang.reflect=ALL-UNNAMED --add-opens=java.base/java.io=ALL-UNNAMED --add-opens=java.base/java.math=ALL-UNNAMED --add-opens=java.base/java.text=ALL-UNNAMED --add-opens=java.base/java.net=ALL-UNNAMED --add-opens=java.base/java.nio=ALL-UNNAMED --add-opens=java.base/sun.nio.ch=ALL-UNNAMED --add-opens=java.base/jdk.internal.misc=ALL-UNNAMED --add-opens=java.base/java.security=ALL-UNNAMED --add-opens=java.base/jdk.internal.reflect=ALL-UNNAMED --add-opens=java.base/java.util.concurrent=ALL-UNNAMED --add-opens=java.sql/java.sql=ALL-UNNAMED -Djdk.xml.maxElementDepth=1000 -Djdk.xml.totalEntitySizeLimit=0 -Djdk.xml.maxGeneralEntitySizeLimit=0 -Dfile.encoding=UTF-8 -Daion84.traceInGamePackets=true -cp "AL-Game-8.0-SNAPSHOT.jar;lib/*" com.aionemu.gameserver.GameServer>> build\dist\start-game.bat
echo set "GS_EXIT=%%ERRORLEVEL%%">> build\dist\start-game.bat
echo if "%%GS_EXIT%%"=="2" goto relaunch>> build\dist\start-game.bat
echo echo GameServer exited with code %%GS_EXIT%%.>> build\dist\start-game.bat
echo pause>> build\dist\start-game.bat
echo exit /b %%GS_EXIT%%>> build\dist\start-game.bat
echo :relaunch>> build\dist\start-game.bat
echo echo GameServer requested restart. Relaunching in 5 seconds...>> build\dist\start-game.bat
echo timeout /t 5 /nobreak ^>nul>> build\dist\start-game.bat
echo goto launch>> build\dist\start-game.bat

echo @echo off> build\dist\start-chat.bat
echo cd /d "%%~dp0AL-Chat">> build\dist\start-chat.bat
echo "%%~dp0..\..\portable-tools\jdk25\bin\java.exe" -Xms256m -Xmx1024m --add-opens=java.base/java.lang=ALL-UNNAMED --add-opens=java.base/java.util=ALL-UNNAMED --add-opens=java.base/java.lang.reflect=ALL-UNNAMED --add-opens=java.base/java.io=ALL-UNNAMED --add-opens=java.base/java.net=ALL-UNNAMED --add-opens=java.base/java.nio=ALL-UNNAMED --add-opens=java.base/java.security=ALL-UNNAMED -cp "AL-Chat-8.0-SNAPSHOT.jar;lib/*" com.aionemu.chatserver.ChatServer>> build\dist\start-chat.bat
echo pause>> build\dist\start-chat.bat

echo @echo off> build\dist\start-all.bat
echo start "Login" cmd /k call "%%~dp0start-login.bat">> build\dist\start-all.bat
echo timeout /t 5 /nobreak ^>nul>> build\dist\start-all.bat
echo start "Chat" cmd /k call "%%~dp0start-chat.bat">> build\dist\start-all.bat
echo timeout /t 3 /nobreak ^>nul>> build\dist\start-all.bat
echo start "Game" cmd /k call "%%~dp0start-game.bat">> build\dist\start-all.bat

echo.
echo === DONE ===
dir build\dist\AL-Login\lib | find /c ".jar"
echo jars in AL-Login\lib
dir build\dist\AL-Login
if "%NO_PAUSE%"=="0" pause
exit /b 0

:dependency_copy_failed
echo ERROR: Maven dependency copy failed.
if "%NO_PAUSE%"=="0" pause
exit /b 1

:maven_build_failed
echo BUILD FAILED
if "%NO_PAUSE%"=="0" pause
exit /b 1
