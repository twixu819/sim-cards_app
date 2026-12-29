@echo off
chcp 65001 >nul
cd /d "%~dp0"

set "JAVA_EXE=%~dp0jdk-17\bin\java.exe"
if not exist "%JAVA_EXE%" set "JAVA_EXE=java"

echo Using Java: "%JAVA_EXE%"
echo Starting SIM accounting app...
echo Browser will open at http://localhost:8090/api/v1/ in 15 seconds...

start "" /b cmd /c "timeout /t 15 /nobreak >nul & start "" "http://localhost:8090/api/v1/""

"%JAVA_EXE%" -jar "%~dp0sim-0.0.1-SNAPSHOT.war"

echo.
echo Application stopped.
pause