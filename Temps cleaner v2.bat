@echo off
@echo Made By @rifkins
color 3
title System Utility Tool

:MAIN_MENU
cls
echo.
echo ==========================================
echo           SYSTEM UTILITY TOOL          
echo             Made By @rifkins            
echo ==========================================
echo.
echo Choose an option:
echo.
echo [1] System Cleanup - Clean temp files, caches, and junk
echo [2] System Information - View disk space and system stats  
echo [3] Network Tools - IP info and connectivity tests
echo [4] Exit
echo.
set /p choice="Enter your choice (1-4): "

if "%choice%"=="1" goto CLEANUP
if "%choice%"=="2" goto SYSINFO
if "%choice%"=="3" goto NETWORK
if "%choice%"=="4" goto EXIT
echo Invalid choice! Please try again.
timeout /t 2 >nul
goto MAIN_MENU

:CLEANUP
cls
echo.
echo ==========================================
echo            SYSTEM CLEANUP              
echo ==========================================
echo.
echo This will clean:
echo   • User Temp and Windows Temp folders
echo   • Prefetch files  
echo   • Browser caches (Chrome, Firefox, Edge)
echo   • Recycle Bin
echo   • Windows Update cleanup files
echo   • System error logs
echo.
echo Note: Some protected files may be skipped (this is normal)
echo.
set /p confirm="Continue with cleanup? (Y/N): "
if /i not "%confirm%"=="Y" goto MAIN_MENU

echo.
echo Starting comprehensive cleanup process...
echo.

:: Initialize counters
set "cleaned=0"
set "errors=0"

:: Clean user temp folder
echo [1/8] Cleaning User Temp folder...
Del /S /F /Q "%temp%" >nul 2>&1
if %errorlevel% equ 0 (
    echo   ✓ User Temp cleaned successfully
    set /a cleaned+=1
) else (
    echo   ✗ Some User Temp files couldn't be deleted ^(files in use^)
    set /a errors+=1
)

:: Clean Windows temp folder
echo [2/8] Cleaning Windows Temp folder...
Del /S /F /Q "%Windir%\Temp" >nul 2>&1
if %errorlevel% equ 0 (
    echo   ✓ Windows Temp cleaned successfully
    set /a cleaned+=1
) else (
    echo   ✗ Some Windows Temp files couldn't be deleted ^(files in use^)
    set /a errors+=1
)

:: Clean Prefetch folder
echo [3/8] Cleaning Prefetch folder...
Del /S /F /Q "C:\WINDOWS\Prefetch" >nul 2>&1
if %errorlevel% equ 0 (
    echo   ✓ Prefetch cleaned successfully
    set /a cleaned+=1
) else (
    echo   ✗ Some Prefetch files couldn't be deleted ^(system protection^)
    set /a errors+=1
)

:: Clean Chrome cache
echo [4/8] Cleaning Chrome browser cache...
if exist "%LocalAppData%\Google\Chrome\User Data\Default\Cache" (
    Del /S /F /Q "%LocalAppData%\Google\Chrome\User Data\Default\Cache" >nul 2>&1
    Del /S /F /Q "%LocalAppData%\Google\Chrome\User Data\Default\Code Cache" >nul 2>&1
    echo   ✓ Chrome cache cleaned
    set /a cleaned+=1
) else (
    echo   - Chrome not found or cache already clean
)

:: Clean Firefox cache
echo [5/8] Cleaning Firefox browser cache...
if exist "%LocalAppData%\Mozilla\Firefox\Profiles" (
    for /d %%i in ("%LocalAppData%\Mozilla\Firefox\Profiles\*") do (
        Del /S /F /Q "%%i\cache2" >nul 2>&1
    )
    echo   ✓ Firefox cache cleaned
    set /a cleaned+=1
) else (
    echo   - Firefox not found or cache already clean
)

:: Clean Edge cache
echo [6/8] Cleaning Microsoft Edge cache...
if exist "%LocalAppData%\Microsoft\Edge\User Data\Default\Cache" (
    Del /S /F /Q "%LocalAppData%\Microsoft\Edge\User Data\Default\Cache" >nul 2>&1
    Del /S /F /Q "%LocalAppData%\Microsoft\Edge\User Data\Default\Code Cache" >nul 2>&1
    echo   ✓ Edge cache cleaned
    set /a cleaned+=1
) else (
    echo   - Edge not found or cache already clean
)

:: Empty Recycle Bin
echo [7/8] Emptying Recycle Bin...
PowerShell.exe -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue" >nul 2>&1
if %errorlevel% equ 0 (
    echo   ✓ Recycle Bin emptied
    set /a cleaned+=1
) else (
    echo   ✗ Recycle Bin couldn't be emptied ^(may be empty or protected^)
    set /a errors+=1
)

:: Clean Windows Update files
echo [8/8] Cleaning Windows Update cache...
Del /S /F /Q "%SystemRoot%\SoftwareDistribution\Download" >nul 2>&1
Del /S /F /Q "%SystemRoot%\Logs\CBS" >nul 2>&1
echo   ✓ Update cache and logs cleaned
set /a cleaned+=1

echo.
echo ===== COMPREHENSIVE CLEANUP SUMMARY =====
echo Successfully cleaned: %cleaned%/8 locations
if %errors% gtr 0 (
    echo Failed operations: %errors%/8 ^(normal - some files are protected/in use^)
) else (
    echo All operations completed successfully!
)
echo.
echo Your system should now be faster and have more free space!
echo.
echo Press any key to return to main menu...
pause >nul
goto MAIN_MENU

:SYSINFO
cls
echo.
echo ==========================================
echo          SYSTEM INFORMATION            
echo ==========================================
echo.
echo Gathering system information...
echo.

:: Display disk space for all drives
echo ===== DISK SPACE USAGE =====
for /f "skip=1 tokens=1,2,3,4" %%a in ('wmic logicaldisk get size^,freespace^,caption') do (
    if not "%%a"=="" (
        set /a "freegb=%%a/1073741824"
        set /a "totalgb=%%b/1073741824"
        set /a "usedgb=totalgb-freegb"
        echo Drive %%c: Used: !usedgb!GB / Total: !totalgb!GB ^(Free: !freegb!GB^)
    )
)

echo.
echo ===== SYSTEM SPECS =====
for /f "delims=" %%a in ('wmic computersystem get TotalPhysicalMemory /value ^| find "="') do set %%a
set /a ramgb=TotalPhysicalMemory/1073741824
echo RAM: %ramgb% GB

for /f "delims=" %%a in ('wmic cpu get name /value ^| find "="') do set %%a
echo CPU: %name%

for /f "delims=" %%a in ('wmic os get caption /value ^| find "="') do set %%a
echo OS: %caption%

echo.
echo Press any key to return to main menu...
pause >nul
goto MAIN_MENU

:NETWORK
cls
echo.
echo ==========================================
echo            NETWORK TOOLS               
echo ==========================================
echo.
echo [1] Show IP Configuration
echo [2] Test Internet Connectivity
echo [3] Flush DNS Cache
echo [4] Back to Main Menu
echo.
set /p netchoice="Enter your choice (1-4): "

if "%netchoice%"=="1" goto IPCONFIG
if "%netchoice%"=="2" goto PINGTEST  
if "%netchoice%"=="3" goto FLUSHDNS
if "%netchoice%"=="4" goto MAIN_MENU
echo Invalid choice! Please try again.
timeout /t 2 >nul
goto NETWORK

:IPCONFIG
echo.
echo ===== IP CONFIGURATION =====
ipconfig /all
echo.
echo Press any key to continue...
pause >nul
goto NETWORK

:PINGTEST
echo.
echo ===== CONNECTIVITY TEST =====
echo Testing connection to Google DNS (8.8.8.8)...
ping -n 4 8.8.8.8
echo.
echo Testing connection to Cloudflare DNS (1.1.1.1)...
ping -n 4 1.1.1.1
echo.
echo Press any key to continue...
pause >nul
goto NETWORK

:FLUSHDNS
echo.
echo ===== FLUSHING DNS CACHE =====
ipconfig /flushdns
echo DNS cache has been flushed successfully!
echo.
echo Press any key to continue...
pause >nul
goto NETWORK

:EXIT
cls
echo.
echo Thank you for using System Utility Tool!
echo Made By @rifkins
echo.
timeout /t 3 >nul
exit