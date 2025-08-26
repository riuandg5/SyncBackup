@echo off

set "TASKNAME=SyncBackup"

schtasks /query /tn "%TASKNAME%" >nul 2>&1
if %errorlevel%==0 (
    schtasks /delete /tn "%TASKNAME%" /f >nul
)

cscript //nologo "%~dp0msgbox.vbs" "Sync descheduled." 3

echo Task "%TASKNAME%" scheduled.
