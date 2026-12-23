@echo off
chcp 65001 > nul
cd /d "%~dp0"
echo Запуск системи обліку SIM-карт...
start "" /b powershell -NoProfile -Command "$ProgressPreference = 'SilentlyContinue'; while (-not (Test-NetConnection -ComputerName localhost -Port 8090 -InformationLevel Quiet -WarningAction SilentlyContinue)) { Start-Sleep -Milliseconds 500 }; Start-Process 'http://localhost:8090/api/v1/'; Start-Sleep -Seconds 3; Write-Host ''; Write-Host '====================================' -ForegroundColor Green; Write-Host '  Сервер запущено' -ForegroundColor Green; Write-Host '====================================' -ForegroundColor Green"
"%~dp0jdk-17\bin\java.exe" -Dfile.encoding=UTF-8 -jar "%~dp0sim-0.0.1-SNAPSHOT.war"
pause