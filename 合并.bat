@echo off
chcp 65001 >nul
title Altogether reForged - Merge the two parts
cd /d "%~dp0"

set "P1=Altogether-reForged-Client.zip.part1"
set "P2=Altogether-reForged-Client.zip.part2"
set "OUT=Altogether-reForged-Client.zip"
set "SZNEW=3133036612"
set "SZOLD=3133036584"
set "SHANEW=593514a95422aecbcc148714ba62c6b9310fe5556c356d0c47f601e2bd38a850"
set "SHAOLD=a5c41d11560a2d347cd6f4143b312453f999d781c8e60590c30efded75950104"

echo.
echo ==========================================================
echo    Merge the two parts into the final zip
echo ==========================================================
echo.

if not exist "%P1%" goto :nof1
if not exist "%P2%" goto :nof2

echo [1/2] Merging ...
del "%OUT%" >nul 2>&1
copy /b "%P1%"+"%P2%" "%OUT%" >nul
for %%I in ("%OUT%") do set "GOT=%%~zI"
if "%GOT%"=="%SZNEW%" goto :check
if "%GOT%"=="%SZOLD%" goto :check
echo       size is %GOT% bytes - retrying via PowerShell ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$a=[IO.File]::OpenRead('%P1%');$b=[IO.File]::OpenRead('%P2%');$o=[IO.File]::Create('%OUT%');$a.CopyTo($o);$b.CopyTo($o);$o.Close();$a.Close();$b.Close()"
for %%I in ("%OUT%") do set "GOT=%%~zI"
if "%GOT%"=="%SZNEW%" goto :check
if "%GOT%"=="%SZOLD%" goto :check
goto :bad

:check
echo [2/2] Verifying SHA256 ...
set "H="
for /f "tokens=1" %%h in ('certutil -hashfile "%OUT%" SHA256 ^| findstr /r "^[0-9a-fA-F][0-9a-fA-F]*$"') do set "H=%%h"
echo.
if /i "%H%"=="%SHANEW%" goto :oknew
if /i "%H%"=="%SHAOLD%" goto :okold

echo   [WARN] SHA256 does not match.
echo   expected : %SHANEW%
echo   got      : %H%
echo   The parts may be corrupted - download them again.
echo.
pause
exit /b 1

:oknew
echo   OK. "%OUT%" is complete and verified (current build).
echo   Extract it, then run install.bat inside the extracted folder.
echo.
pause
exit /b 0

:okold
echo   OK. "%OUT%" is complete and verified (older build).
echo   This build has a known line-ending bug in the bundled
echo   installer. Download "install.bat" (3 KB) next to this script
echo   and copy it over the one inside the extracted folder.
echo.
pause
exit /b 0

:nof1
echo   [ERROR] %P1% not found. Put both parts in the same folder.
pause
exit /b 1

:nof2
echo   [ERROR] %P2% not found. Put both parts in the same folder.
pause
exit /b 1

:bad
echo   [ERROR] Merge failed - the result is %GOT% bytes.
echo   Expected %SZNEW% bytes. Free up disk space and try again.
pause
exit /b 1
