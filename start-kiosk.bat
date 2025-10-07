@echo off
echo ================================
echo     KIOSK SCANNER LAUNCHER
echo ================================

REM Start the scanner with HTTP
echo Starting scanner...
cd /d "M:\thesis\kiosk-scanner-app"
set USE_HTTPS=false
start "Scanner" python app.py

REM Wait for scanner to start
echo Waiting for scanner to start...
timeout /t 8

REM Start Chrome with mixed content allowed for kiosk
echo Starting kiosk browser...
start chrome ^
  --kiosk ^
  --disable-web-security ^
  --allow-running-insecure-content ^
  --disable-features=VizDisplayCompositor ^
  --user-data-dir="M:\thesis\chrome-kiosk-data" ^
  "https://fe-hd7w.vercel.app"

echo ================================
echo     KIOSK STARTED SUCCESSFULLY
echo ================================
echo Scanner: http://192.168.100.34:5000
echo Frontend: https://fe-hd7w.vercel.app
echo ================================
