@echo off
chcp 65001 >nul
title Altogether reForged - Merge the two parts
cd /d "%~dp0"

set "P1=Altogether-reForged-Client.zip.part1"
set "P2=Altogether-reForged-Client.zip.part2"
set "OUT=Altogether-reForged-Client.zip"
set "SZCUR=3133036609"
set "SZ2=3133036612"
set "SZ1=3133036584"
set "SHACUR=3eff169a2263d8215d3630f77fad3071064f2f6bee5789aebe501ff2c6bab79a"
set "SHA2=593514a95422aecbcc148714ba62c6b9310fe5556c356d0c47f601e2bd38a850"
set "SHA1=a5c41d11560a2d347cd6f4143b312453f999d781c8e60590c30efded75950104"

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
if "%GOT%"=="%SZCUR%" goto :check
if "%GOT%"=="%SZ2%" goto :check
if "%GOT%"=="%SZ1%" goto :check
echo       size is %GOT% bytes - retrying via PowerShell ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$a=[IO.File]::OpenRead('%P1%');$b=[IO.File]::OpenRead('%P2%');$o=[IO.File]::Create('%OUT%');$a.CopyTo($o);$b.CopyTo($o);$o.Close();$a.Close();$b.Close()"
for %%I in ("%OUT%") do set "GOT=%%~zI"
if "%GOT%"=="%SZCUR%" goto :check
if "%GOT%"=="%SZ2%" goto :check
if "%GOT%"=="%SZ1%" goto :check
goto :bad

:check
echo [2/2] Verifying SHA256 ...
set "H="
for /f "tokens=1" %%h in ('certutil -hashfile "%OUT%" SHA256 ^| findstr /r "^[0-9a-fA-F][0-9a-fA-F]*$"') do set "H=%%h"
echo.
if /i "%H%"=="%SHACUR%" goto :okcur
if /i "%H%"=="%SHA2%" goto :okold
if /i "%H%"=="%SHA1%" goto :okold

echo   [WARN] SHA256 does not match.
echo   expected : %SHACUR%
echo   got      : %H%
echo   The parts may be corrupted - download them again.
echo.
pause
exit /b 1

:okcur
echo   OK. "%OUT%" is complete and verified (latest build).
echo   Extract it, then run the installer inside the folder.
echo.
pause
exit /b 0

:okold
echo   OK. "%OUT%" is complete and verified (older build).
echo   The installer bundled in that build has a known bug.
echo   Download "install.bat" (3 KB) next to this script and copy
echo   it over the installer inside the extracted folder.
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
echo   Expected %SZCUR% bytes. Free up disk space and try again.
pause
exit /b 1
