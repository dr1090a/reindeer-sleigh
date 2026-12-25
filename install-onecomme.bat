@echo off
rem Copies this page into OneComme's template folder so it can read Super Chats from OneComme.
rem Run it again after index.html changes.
set "SRC=%~dp0"
set "TPL=%APPDATA%\onecomme\templates\custom"
set "DST=%TPL%\reindeer-sleigh"
if not exist "%TPL%" (
  echo OneComme template folder not found: %TPL%
  if not "%1"=="nopause" pause
  exit /b 1
)
if not exist "%DST%" mkdir "%DST%"
copy /Y "%SRC%index.html" "%DST%\" >nul || goto fail
copy /Y "%SRC%template.json" "%DST%\" >nul || goto fail
echo Installed to: %DST%
dir /b "%DST%"
echo.
echo OBS browser source URL:
echo http://localhost:11180/templates/custom/reindeer-sleigh/index.html?arrive=8000
if not "%1"=="nopause" pause
exit /b 0
:fail
echo Copy failed.
if not "%1"=="nopause" pause
exit /b 1
