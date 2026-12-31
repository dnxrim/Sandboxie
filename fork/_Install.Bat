@echo off
net session >nul 2>&1
if not %errorLevel% == 0 (
 echo.
 echo Error No Admin!
 echo.
 pause
 Exit
)
%~dps0kmdutil install SbieDrv %~dps0SbieDrv.sys type=kernel start=demand "msgfile=%~dps0SbieMsg.dll" altitude=86900
%~dps0kmdutil install SbieSvc %~dps0SbieSvc.exe type=own start=auto display=Sandboxie Service group=UIGroup msgfile=%~dps0SbieMsg.dll
reg.exe ADD HKLM\SYSTEM\ControlSet001\Services\SbieSvc /v PreferExternalManifest /t REG_DWORD /d 1
sc start SbieDrv
sc start SbieSvc
