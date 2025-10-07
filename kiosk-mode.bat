@echo off
echo Starting Kiosk Mode...

REM Start the scanner with HTTPS
cd /d "M:\thesis\kiosk-scanner-app"
set USE_HTTPS=true
start "Scanner" python app.py

REM Wait for scanner to start
timeout /t 8

REM Start Chrome in kiosk mode with SSL error ignoring
start chrome --kiosk --ignore-certificate-errors --ignore-ssl-errors --allow-running-insecure-content --disable-web-security --user-data-dir="M:\thesis\chrome-kiosk-data" "https://fe-hd7w.vercel.app"

echo Kiosk started!
