@echo off
echo Starting Kiosk Scanner Setup...

REM Start the scanner with HTTPS
cd /d "M:\thesis\kiosk-scanner-app"
set USE_HTTPS=true
start "Scanner" python app.py

REM Wait for scanner to start
timeout /t 5

REM Open browser and accept certificate
echo Opening browser to accept SSL certificate...
start chrome --ignore-certificate-errors --ignore-ssl-errors --allow-running-insecure-content --disable-web-security --user-data-dir="M:\thesis\chrome-kiosk-data" "https://192.168.100.34:5000"

echo Kiosk setup complete!
pause
