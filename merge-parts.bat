@echo off
chcp 65001 >nul
title Altogether reForged - Merge the two parts
cd /d "%~dp0"

set "P1=Altogether-reForged-Client.zip.part1"
set "P2=Altogether-reForged-Client.zip.part2"
set "OUT=Altogether-reForged-Client.zip"
set "WANT=3133036584"
set "SHA=a5c41d11560a2d347cd6f4143b312453f999d781c8e60590c30efded75950104"

echo.
echo ==========================================================
echo    Merge the two parts into the final zip
echo ==========================================================
echo.

if not exist "%P1%" goto :nof1
if not exist "%P2%" goto :nof2

echo [1/2] Merging ...
copy /b "%P1%"+"%P2%" "%OUT%" >nul
for %%I in ("%OUT%") do set "GOT=%%~zI"
if not "%GOT%"=="%WANT%" goto :fallback
goto :check

:fallback
echo       merging via PowerShell ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$a=[IO.File]::OpenRead('%P1%');$b=[IO.File]::OpenRead('%P2%');$o=[IO.File]::Create('%OUT%');$a.CopyTo($o);$b.CopyTo($o);$o.Close();$a.Close();$b.Close()"
for %%I in ("%OUT%") do set "GOT=%%~zI"
if not "%GOT%"=="%WANT%" goto :bad

:check
echo [2/2] Verifying SHA256 ...
set "H="
for /f "tokens=1" %%h in ('certutil -hashfile "%OUT%" SHA256 ^| findstr /r "^[0-9a-fA-F][0-9a-fA-F]*$"') do set "H=%%h"
echo.
if /i "%H%"=="%SHA%" (
    echo   OK. "%OUT%" is complete and verified.
    echo   Extract it, then run 安装.bat inside the extracted folder.
    echo.
    pause
    exit /b 0
)
echo   [WARN] SHA256 does not match.
echo   expected : %SHA%
echo   got      : %H%
echo   The parts may be corrupted - download them again.
echo.
pause
exit /b 1

:nof1
echo   [ERROR] %P1% not found. Put both parts in the same folder.
pause
exit /b 1

:nof2
echo   [ERROR] %P2% not found. Put both parts in the same folder.
pause
exit /b 1

:bad
echo   [ERROR] Merge failed - the result is %GOT% bytes, expected %WANT%.
echo   Free up disk space and try again.
pause
exit /b 1
