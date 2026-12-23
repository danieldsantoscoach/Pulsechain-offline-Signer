@echo off
cd /d "%~dp0"
start "PulseChain Server" /min python -m http.server 6500 --bind 127.0.0.1
timeout /t 1 >nul
start "" "http://127.0.0.1:6500/Prepare%20Transaction%20v0.1.html"
start "" "http://127.0.0.1:6500/Broadcast%20Transaction%20v0.1.html"
