@echo off
net session >nul 2>&1
if not %errorLevel% == 0 (
 echo.
 echo Error No Admin!
 echo.
 pause
 Exit
)
sc stop SbieSvc
timeout /t 5 /nobreak >nul
sc stop SbieDrv
reg.exe delete HKLM\SYSTEM\CurrentControlSet\Services\SbieSvc /v PreferExternalManifest /f
sc delete SbieSvc
sc delete SbieDrv
pause
