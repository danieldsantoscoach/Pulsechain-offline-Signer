@echo off
setlocal
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
    echo Python 3 nao foi encontrado.
    pause
    exit /b
)
start "PulseChain Server" /min python -m http.server 6500 --bind 127.0.0.1
set /a attempts=0
:wait
powershell -NoProfile -Command "if ((Test-NetConnection 127.0.0.1 -Port 6500).TcpTestSucceeded) { exit 0 } else { exit 1 }" && goto ready
set /a attempts+=1
if %attempts% geq 30 goto error
timeout /t 1 >nul
goto wait
:ready
start "" "http://127.0.0.1:6500/Prepare%20Transaction%20v0.1.html"
start "" "http://127.0.0.1:6500/Broadcast%20Transaction%20v0.1.html"
exit /b
:error
echo O servidor local nao respondeu a tempo.
pause
