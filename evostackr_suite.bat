@echo off
title EvoStackr Ultimate Windows Control Center v1.0
color 0A
mode con: cols=95 lines=35

:MAIN_MENU
cls
echo =========================================================================================
echo      ______ _    _  ____   _____ _______       _____ _  ________ _____  
echo     ^|  ____^| ^|  ^| ^|/ __ \ / ____^|__   __^|/\   / ____^| ^|/ /  ____^|  __ \ 
echo     ^| ^|__  ^| ^|  ^| ^| ^|  ^| ^| (___    ^| ^|  /  \ ^| ^|    ^| ' /^| ^|__  ^| ^|__) ^|
echo     ^|  __^| ^| ^|  ^| ^| ^|  ^| ^|\___ \   ^| ^| / /\ \^| ^|    ^|  ^< ^|  __^| ^|  _  / 
echo     ^| ^|____^| ^|__^| ^| ^|__^| ^|____) ^|  ^| ^|/ ____ \ ^|____^| . \^| ^|____^| ^| \ \ 
echo     ^|______^|\____/ \____/^|_____/   ^|_^/_/    \_\_____^|_^|\_\______^|_^|  \_\
echo.
echo                     ULTIMATE WINDOWS CONTROL CENTER (CLI SUITE)
echo =========================================================================================
echo   Date: %date%   ^|   Time: %time%   ^|   User: %username%
echo =========================================================================================
echo.
echo   [1] Deep System ^& Hardware Inspector
echo   [2] Network ^& Multi-DNS Ping Benchmark
echo   [3] Safe PC Junk ^& Cache Cleaner
echo   [4] Live Process ^& Task Manager
echo   [5] Secret Folder Locker / Unlocker
echo   [6] Quick Folder Backup Utility
echo   [7] Power ^& Auto-Shutdown Scheduler
echo   [8] Export Full System Audit Report (TXT)
echo   [9] Change Terminal Color Theme
echo   [0] Exit Control Center
echo.
echo =========================================================================================
set /p "choice=Select an option (0-9): "

if "%choice%"=="1" goto SYS_INFO
if "%choice%"=="2" goto NET_TOOL
if "%choice%"=="3" goto CLEANER
if "%choice%"=="4" goto TASK_MGR
if "%choice%"=="5" goto LOCKER
if "%choice%"=="6" goto BACKUP
if "%choice%"=="7" goto POWER_MGR
if "%choice%"=="8" goto EXPORT_LOG
if "%choice%"=="9" goto THEME_MENU
if "%choice%"=="0" goto EXIT_APP

echo.
echo [ERROR] Invalid choice! Please enter a number between 0 and 9.
timeout /t 2 >nul
goto MAIN_MENU

:: ============================================================================
:: MODULE 1: SYSTEM & HARDWARE INSPECTOR
:: ============================================================================
:SYS_INFO
cls
echo =========================================================================================
echo                        [1] DEEP SYSTEM ^& HARDWARE INSPECTOR
echo =========================================================================================
echo.
echo --- OS ^& Computer Info ---
wmic os get Caption, Version, OSArchitecture /value | findstr "="
echo.
echo --- Processor (CPU) Info ---
wmic cpu get Name, NumberOfCores, MaxClockSpeed /value | findstr "="
echo.
echo --- Graphics Card (GPU) Info ---
wmic path win32_VideoController get Name /value | findstr "="
echo.
echo --- Storage Drives Status ---
wmic logicaldisk get DeviceID, VolumeName, FreeSpace, Size
echo.
echo =========================================================================================
pause
goto MAIN_MENU

:: ============================================================================
:: MODULE 2: NETWORK & PING BENCHMARK
:: ============================================================================
:NET_TOOL
cls
echo =========================================================================================
echo                      [2] NETWORK ^& MULTI-DNS PING BENCHMARK
echo =========================================================================================
echo.
echo   [1] Flush DNS Cache
echo   [2] Benchmark Google (8.8.8.8) ^& Cloudflare (1.1.1.1) Ping
echo   [3] Test Custom Website / Domain Ping
echo   [4] Check Active Listening Ports (Netstat)
echo   [5] Back to Main Menu
echo.
set /p "net_opt=Choose network tool (1-5): "

if "%net_opt%"=="1" (
    echo.
    ipconfig /flushdns
    pause
    goto NET_TOOL
)
if "%net_opt%"=="2" (
    echo.
    echo --- Testing Google DNS (8.8.8.8) ---
    ping 8.8.8.8 -n 4
    echo.
    echo --- Testing Cloudflare DNS (1.1.1.1) ---
    ping 1.1.1.1 -n 4
    pause
    goto NET_TOOL
)
if "%net_opt%"=="3" (
    echo.
    set /p "target_host=Enter domain name (e.g. github.com): "
    ping %target_host% -n 4
    pause
    goto NET_TOOL
)
if "%net_opt%"=="4" (
    echo.
    echo --- Active Listening Ports ---
    netstat -an | findstr "LISTENING"
    pause
    goto NET_TOOL
)
if "%net_opt%"=="5" goto MAIN_MENU
goto NET_TOOL

:: ============================================================================
:: MODULE 3: SAFE PC JUNK CLEANER
:: ============================================================================
:CLEANER
cls
echo =========================================================================================
echo                         [3] SAFE PC JUNK ^& CACHE CLEANER
echo =========================================================================================
echo.
echo [Step 1/3] Checking current C: drive free space...
dir C:\ | findstr /I "bytes free"
echo.
echo [Step 2/3] Cleaning User Temporary Files (%TEMP%)...
del /q /f /s "%TEMP%\*" >nul 2>&1
echo Done!
echo.
echo [Step 3/3] Checking updated C: drive free space...
dir C:\ | findstr /I "bytes free"
echo.
echo =========================================================================================
echo Cleanup finished safely!
pause
goto MAIN_MENU

:: ============================================================================
:: MODULE 4: LIVE PROCESS & TASK MANAGER
:: ============================================================================
:TASK_MGR
cls
echo =========================================================================================
echo                         [4] LIVE PROCESS ^& TASK MANAGER
echo =========================================================================================
echo.
echo   [1] List Top Running Processes
echo   [2] Search Process by Name
echo   [3] Kill Process by Name (e.g. notepad.exe)
echo   [4] Back to Main Menu
echo.
set /p "tm_opt=Choose option (1-4): "

if "%tm_opt%"=="1" (
    tasklist /fo table | more
    pause
    goto TASK_MGR
)
if "%tm_opt%"=="2" (
    set /p "proc_name=Enter process name to search: "
    tasklist | findstr /I "%proc_name%"
    pause
    goto TASK_MGR
)
if "%tm_opt%"=="3" (
    set /p "kill_name=Enter exact process name to kill (e.g. notepad.exe): "
    taskkill /F /IM "%kill_name%"
    pause
    goto TASK_MGR
)
if "%tm_opt%"=="4" goto MAIN_MENU
goto TASK_MGR

:: ============================================================================
:: MODULE 5: SECRET FOLDER LOCKER
:: ============================================================================
:LOCKER
cls
echo =========================================================================================
echo                         [5] SECRET FOLDER LOCKER / UNLOCKER
echo =========================================================================================
echo.
if EXIST "Control Panel.{21EC2020-3AEA-1069-A2DD-08002B30309D}" goto UNLOCK_VAULT
if NOT EXIST Vault goto CREATE_VAULT

echo Vault folder is currently UNLOCKED.
set /p "lock_cho=Do you want to LOCK the Vault folder? (Y/N): "
if /I "%lock_cho%"=="Y" (
    ren Vault "Control Panel.{21EC2020-3AEA-1069-A2DD-08002B30309D}"
    attrib +h +s "Control Panel.{21EC2020-3AEA-1069-A2DD-08002B30309D}"
    echo Vault is now LOCKED and HIDDEN!
)
pause
goto MAIN_MENU

:CREATE_VAULT
mkdir Vault
echo New 'Vault' folder created! Put your files inside it, then lock it.
pause
goto MAIN_MENU

:UNLOCK_VAULT
echo Vault folder is currently LOCKED.
set /p "vault_pass=Enter password to unlock (Default: 1234): "
if "%vault_pass%"=="1234" (
    attrib -h -s "Control Panel.{21EC2020-3AEA-1069-A2DD-08002B30309D}"
    ren "Control Panel.{21EC2020-3AEA-1069-A2DD-08002B30309D}" Vault
    echo Vault UNLOCKED successfully!
) else (
    echo [ERROR] Wrong password!
)
pause
goto MAIN_MENU

:: ============================================================================
:: MODULE 6: QUICK FOLDER BACKUP UTILITY
:: ============================================================================
:BACKUP
cls
echo =========================================================================================
echo                          [6] QUICK FOLDER BACKUP UTILITY
echo =========================================================================================
echo.
set /p "src_dir=Enter full path of folder to backup: "
if not exist "%src_dir%" (
    echo [ERROR] Folder does not exist!
    pause
    goto MAIN_MENU
)
set "bkp_name=backup_%random%"
mkdir "backups\%bkp_name%"
echo Copying files to backups\%bkp_name% ...
xcopy "%src_dir%\*" "backups\%bkp_name%\" /E /I /Y
echo.
echo Backup completed successfully!
pause
goto MAIN_MENU

:: ============================================================================
:: MODULE 7: POWER & AUTO-SHUTDOWN SCHEDULER
:: ============================================================================
:POWER_MGR
cls
echo =========================================================================================
echo                        [7] POWER ^& AUTO-SHUTDOWN SCHEDULER
echo =========================================================================================
echo.
echo   [1] Schedule Shutdown (Custom Minutes)
echo   [2] Schedule Restart (Custom Minutes)
echo   [3] Cancel Any Scheduled Shutdown/Restart
echo   [4] Back to Main Menu
echo.
set /p "pwr_opt=Choose option (1-4): "

if "%pwr_opt%"=="1" (
    set /p "mins=Shutdown after how many minutes?: "
    set /a secs=%mins%*60
    shutdown -s -t %secs%
    echo Shutdown scheduled in %mins% minutes.
    pause
    goto POWER_MGR
)
if "%pwr_opt%"=="2" (
    set /p "mins=Restart after how many minutes?: "
    set /a secs=%mins%*60
    shutdown -r -t %secs%
    echo Restart scheduled in %mins% minutes.
    pause
    goto POWER_MGR
)
if "%pwr_opt%"=="3" (
    shutdown -a
    echo Scheduled power action cancelled!
    pause
    goto POWER_MGR
)
if "%pwr_opt%"=="4" goto MAIN_MENU
goto POWER_MGR

:: ============================================================================
:: MODULE 8: EXPORT FULL SYSTEM AUDIT REPORT
:: ============================================================================
:EXPORT_LOG
cls
echo =========================================================================================
echo                       [8] EXPORTING SYSTEM AUDIT REPORT
echo =========================================================================================
echo.
set "log_file=logs\audit_report_%random%.txt"
echo Generating report: %log_file% ...
echo === EVOSTACKR SYSTEM AUDIT REPORT === > "%log_file%"
echo Generated on: %date% at %time% >> "%log_file%"
echo. >> "%log_file%"
echo --- SYSTEM INFO --- >> "%log_file%"
systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"System Type" /C:"Total Physical Memory" >> "%log_file%"
echo. >> "%log_file%"
echo --- ACTIVE TASKS --- >> "%log_file%"
tasklist >> "%log_file%"
echo.
echo Report saved successfully to %log_file%!
pause
goto MAIN_MENU

:: ============================================================================
:: MODULE 9: TERMINAL THEME SWITCHER
:: ============================================================================
:THEME_MENU
cls
echo =========================================================================================
echo                          [9] TERMINAL COLOR THEME SWITCHER
echo =========================================================================================
echo.
echo   [1] Hacker Green (Default)
echo   [2] Cyber Cyan
echo   [3] Red Alert
echo   [4] Classic White on Blue
echo   [5] Gold Matrix
echo   [6] Back to Main Menu
echo.
set /p "th_opt=Select theme (1-6): "

if "%th_opt%"=="1" color 0A
if "%th_opt%"=="2" color 0B
if "%th_opt%"=="3" color 0C
if "%th_opt%"=="4" color 1F
if "%th_opt%"=="5" color 0E
if "%th_opt%"=="6" goto MAIN_MENU
goto THEME_MENU

:EXIT_APP
cls
echo Thank you for using EvoStackr Control Center!
timeout /t 2 >nul
exit