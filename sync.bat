@echo off
setlocal enabledelayedexpansion

set "KEEP_LOGS=5"

set "SCRIPT_DIR=%~dp0"
set "SOURCE_LIST=%SCRIPT_DIR%SOURCES.txt"
set "IGNORE_LIST=%SCRIPT_DIR%IGNORE.txt"
set "BACKUP_ROOT=%SCRIPT_DIR%BACKUP"
set "LOG_PREFIX=%SCRIPT_DIR%sync_"

set /a LAST_LOG=%KEEP_LOGS%

if exist "%LOG_PREFIX%%LAST_LOG%.log" del /f /q "%LOG_PREFIX%%LAST_LOG%.log"

for /l %%G in (%LAST_LOG%,-1,1) do (
    set /a NEXT=%%G+1
    if exist "%LOG_PREFIX%%%G.log" ren "%LOG_PREFIX%%%G.log" "sync_!NEXT!.log"
)

set "LOGFILE=%LOG_PREFIX%1.log"

if not exist "%BACKUP_ROOT%" (
    mkdir "%BACKUP_ROOT%"
)

if not exist "%SOURCE_LIST%" (
    echo [%DATE% %TIME%] ERROR: SOURCES.txt not found >> "%LOGFILE%"
    tasklist /fi "imagename eq wscript.exe" /fi "windowtitle eq Backup Sync Error" | find /i "wscript.exe" >nul
    if errorlevel 1 (
        wscript "%SCRIPT_DIR%msgbox.vbs" "Sync Error: SOURCES.txt not found in !SCRIPT_DIR!"
    )
    exit /b
)

set "EXCLUDES="
if exist "%IGNORE_LIST%" (
    for /f "usebackq tokens=* delims=" %%I in ("%IGNORE_LIST%") do (
        set "PAT=%%I"
        if not "!PAT!"=="" (
            set "PAT=!PAT:"=!"
            if not "!PAT:~0,1!"=="#" (
                set "EXCLUDES=!EXCLUDES! /XD "!PAT!" /XF "!PAT!""
            )
        )
    )
)

echo ================================================== >> "%LOGFILE%"
echo [%DATE% %TIME%] Starting sync >> "%LOGFILE%"

for /f "usebackq tokens=* delims=" %%A in ("%SOURCE_LIST%") do (
    set "SRC=%%A"
    if exist "!SRC!" (
	for %%D in ("!SRC!") do set "DRIVE=%%~dD"
        set "DRIVE=!DRIVE::=!"

	set "PATH_ONLY=!SRC:~2!"

	set "RELATIVE=!DRIVE!!PATH_ONLY!"
        
        set "DST=%BACKUP_ROOT%\!RELATIVE!"

	echo. >> "%LOGFILE%"
        echo [%DATE% %TIME%] Syncing "!SRC!" to "!DST!" >> "%LOGFILE%"
        robocopy "!SRC!" "!DST!" /E /XO /NJH /NJS !EXCLUDES! >> "%LOGFILE%" 2>&1
    ) else (
        echo [%DATE% %TIME%] WARNING: Source path "!SRC!" does not exist >> "%LOGFILE%"
    )
)

echo. >> "%LOGFILE%"
echo [%DATE% %TIME%] Sync complete >> "%LOGFILE%"
echo ================================================== >> "%LOGFILE%"

endlocal
