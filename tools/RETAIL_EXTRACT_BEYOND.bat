@echo off
REM Beyond extractor для 8.4 - вытаскивает серверные файлы из клиента
REM Клади рядом с папкой AION

set CLIENT=C:\Gameforge\AION
set TOOLS=%~dp0tools\encdec
set OUT=%~dp0aion_extracted_server

mkdir "%OUT%"

echo === Распаковка PAKов через pak2zip.exe (Beyond) ===
for /R "%CLIENT%\Data" %%f in (*.pak) do (
  echo %%f
  "%TOOLS%\pak2zip.exe" "%%f" "%OUT%\%%~nxf.zip"
)

echo === Распаковка ZIPов ===
cd /d "%OUT%"
for %%z in (*.zip) do (
  powershell -command "Expand-Archive -Force '%%z' '.'"
)

echo === Конверт BXML -> XML через xml.exe ===
for /R "%OUT%" %%x in (*.bxml) do (
  "%TOOLS%\xml.exe" "%%x"
)

echo === Поиск серверных файлов ===
dir /s "%OUT%\*skill*.xml" /b
dir /s "%OUT%\*item*.xml" /b
dir /s "%OUT%\*npc*.xml" /b
dir /s "%OUT%\*quest*.xml" /b

echo Готово в %OUT%
pause
