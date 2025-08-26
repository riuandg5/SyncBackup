@echo off

set "TASKNAME=SyncBackup"
set "BATPATH=%~dp0sync_silent.vbs"

schtasks /query /tn "%TASKNAME%" >nul 2>&1
if %errorlevel%==0 (
    schtasks /delete /tn "%TASKNAME%" /f >nul
)

schtasks /create ^
    /tn "%TASKNAME%" ^
    /tr "\"%BATPATH%\"" ^
    /sc minute ^
    /mo 15 ^
    /ru %USERNAME% ^
    /f

cscript //nologo "%~dp0msgbox.vbs" "Sync scheduled every 15 minutes." 3

echo Task "%TASKNAME%" scheduled.
