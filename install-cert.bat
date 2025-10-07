@echo off
echo Adding SSL certificate to Windows trust store...

REM Navigate to certs directory
cd /d "M:\thesis\kiosk-scanner-app\certs"

REM Import certificate to trusted root certification authorities
certlm.msc -c -s -r localMachine -store Root cert.pem

echo Certificate added to trust store!
echo Restart your browser for changes to take effect.
pause
