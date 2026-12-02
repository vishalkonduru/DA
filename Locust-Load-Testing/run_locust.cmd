@echo off
setlocal
cd /d "%~dp0"

REM Run the Locust load test from this folder.
REM Install Locust first with: python -m pip install locust

locust -f locustfile.py --host https://jsonplaceholder.typicode.com --headless -u 50 -r 5 -t 1m --csv locust_50

echo.
echo Locust test finished. Check the locust_50*.csv report files in this folder.
pause
