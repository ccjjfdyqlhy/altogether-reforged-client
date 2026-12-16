@echo off
chcp 65001 >nul
setlocal EnableExtensions
title Altogether reForged - Client Pack Installer

cd /d "%~dp0"

echo.
echo ==========================================================
echo    Altogether reForged  -  Client Pack Installer
echo ==========================================================
echo.
echo   Server address : cried-possibility.tun.ply.gg:25565
echo   Minecraft      : 1.20.1  +  Minecraft Forge 47.3.10
echo   Modpack size   : about 1.5 GB
echo.

if not exist "Launcher\prismlauncher.exe" (
    echo [ERROR] Launcher\prismlauncher.exe not found.
    echo         Please run this script from the root of the unpacked archive.
    echo.
    goto :fail
)

if not exist "Modpack\mods" (
    echo [ERROR] Modpack\ directory is missing or incomplete.
    echo         Please re-unpack the archive.
    echo.
    goto :fail
)

set "LAUNCHER=%CD%\Launcher"
set "PACK=%CD%\Modpack"
set "INST=%LAUNCHER%\instances\altogether-reforged"
set "MCDIR=%INST%\minecraft"
set "JAVAW=%LAUNCHER%\java\jre\bin\javaw.exe"

echo [1/4] Preparing instance folder ...
if exist "%INST%\instance.cfg" (
    echo       Existing instance found - it will be refreshed.
) else (
    echo       Creating new instance ...
)
mkdir "%INST%" >nul 2>&1
mkdir "%MCDIR%" >nul 2>&1

echo [2/4] Writing instance configuration ...
rem  PrismLauncher reads instance.cfg as a flat key=value file (no [group] header)
> "%INST%\instance.cfg" echo ConfigVersion=1.3
>> "%INST%\instance.cfg" echo InstanceType=OneSix
>> "%INST%\instance.cfg" echo iconKey=default
>> "%INST%\instance.cfg" echo name=Altogether reForged
if exist "%JAVAW%" >> "%INST%\instance.cfg" echo OverrideJavaLocation=true
if exist "%JAVAW%" >> "%INST%\instance.cfg" echo JavaPath=%JAVAW%

> "%INST%\mmc-pack.json" echo {
>> "%INST%\mmc-pack.json" echo   "formatVersion": 1,
>> "%INST%\mmc-pack.json" echo   "components": [
>> "%INST%\mmc-pack.json" echo     { "uid": "net.minecraft", "version": "1.20.1", "important": true },
>> "%INST%\mmc-pack.json" echo     { "uid": "net.minecraftforge", "version": "47.3.10" }
>> "%INST%\mmc-pack.json" echo   ]
>> "%INST%\mmc-pack.json" echo }

echo [3/4] Copying modpack files, please wait ...
robocopy "%PACK%" "%MCDIR%" /E /MT:8 /NFL /NDL /NJH /NP /R:1 /W:1
if errorlevel 8 (
    echo.
    echo [ERROR] Copying the modpack failed ^(robocopy exit code above^).
    echo.
    goto :fail
)

echo [4/4] Starting PrismLauncher ...
start "" "%LAUNCHER%\prismlauncher.exe"

echo.
echo ==========================================================
echo    Installation finished.
echo.
echo    1. In PrismLauncher, add / log in a Minecraft account
echo       ^(offline mode also works^).
echo    2. Select the "Altogether reForged" instance on the left.
echo    3. Click "Launch". The first start downloads Minecraft,
echo       Forge and the libraries - allow it a few minutes.
echo    4. Join the server: cried-possibility.tun.ply.gg
echo       ^(the address is already saved in the server list^).
echo.
echo    Chinese instructions: see README.md
echo ==========================================================
echo.
pause
exit /b 0

:fail
echo   Installation aborted. See README.md for help.
echo.
pause
exit /b 1
