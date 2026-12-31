@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Explorer Settings Tweaker - Windows 10 / 11

rem =====================================================================
rem  FILE EXPLORER SETTINGS  (Windows 10 + Windows 11)
rem  Version V6
rem ---------------------------------------------------------------------
rem  Applies exactly the options shown in the reference screenshots:
rem
rem    General tab
rem      - Open File Explorer to ................. This PC
rem      - Show recently used files .............. OFF (unchecked)
rem      - Show frequently used folders .......... OFF (unchecked)
rem      - Show files from Office.com ............ OFF (unchecked)
rem
rem    View tab
rem      - Navigation pane ....................... already ON by default,
rem        intentionally NOT modified: its state lives inside a binary
rem        UI blob (PageSpaceControlSizer) that also stores the pane
rem        width, and touching it would break the "nothing unrelated"
rem        safety rule.
rem      - Compact view .......................... OFF (unchecked)
rem      - Item check boxes ...................... ON  (checked)
rem      - File name extensions .................. ON  (checked)
rem      - Hidden items .......................... ON  (checked)
rem
rem  SAFETY RULES
rem    - No administrator rights are needed or requested: every value is
rem      per-user (HKCU), so the script runs as the signed-in account.
rem    - Only the eight per-user (HKCU) values listed above are written.
rem    - Confirmation is asked before anything changes, and the previous
rem      values are saved to a .reg file in the user profile for undo.
rem    - ShellState / Bags / BagMRU binaries are never touched.
rem    - No policy keys, no value is deleted, nothing else is modified.
rem    - Run while signed in to the account you want to configure,
rem      because HKCU belongs to the account that started the script.
rem =====================================================================

set "REG_FAIL=0"
set "WRITE_OK=0"
set "EXP=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer"
set "ADV=%EXP%\Advanced"

rem =====================================================================
rem  STEP 1 - Show what will change and ask for confirmation.
rem  No administrator rights: all eight values are HKCU for this account.
rem =====================================================================
echo.
echo =====================================================================
echo   FILE EXPLORER SETTINGS - CONFIRMATION
echo =====================================================================
echo.
echo   This will write eight per-user ^(HKCU^) Explorer settings for the
echo   account running this script, then restart File Explorer.
echo.
echo   WARNING: restarting Explorer closes all open Explorer windows
echo   and interrupts any file copy/move operations in progress.
echo   Save your work and let file operations finish first.
echo.
echo   Note: Compact view and Show files from Office.com are Windows 11
echo   options; on Windows 10 their values are written but have no effect.
echo.
choice /c YN /n /m "  Apply these settings and restart Explorer? [Y/N]: "
if not errorlevel 1 goto :Cancelled
if errorlevel 2 goto :Cancelled
goto :Confirmed
:Cancelled
echo.
echo   Cancelled. No changes were made.
timeout /t 5 /nobreak >nul
if errorlevel 1 call :Sleep 5
exit /b 2
:Confirmed

rem =====================================================================
rem  STEP 2 - Save the previous values to a .reg file for undo.
rem  A value that does not exist yet is saved as a deletion entry, so
rem  importing the file restores the exact previous state. An existing
rem  backup file is never overwritten; -1, -2, ... is appended instead.
rem =====================================================================
set "BACKUP=%USERPROFILE%\Explorer-Settings-Previous.reg"
set /a BAKN=0
:FindBackupName
if exist "%BACKUP%" goto :NextBackupName
rem A dangling symlink/junction at this name is invisible to
rem "if exist", yet writing would follow it and truncate its target.
rem Get-Item still sees the link itself, so such a name is skipped
rem exactly like an existing file. (If PowerShell is unavailable the
rem check simply finds nothing and the old behaviour applies.)
set "BACKUP_LINK="
for /f "delims=" %%L in ('powershell -NoProfile -Command "if($null -ne (Get-Item -LiteralPath $env:BACKUP -Force -ErrorAction SilentlyContinue)){'link'}" 2^>nul') do set "BACKUP_LINK=%%L"
if defined BACKUP_LINK goto :NextBackupName
goto :BackupNameFound
:NextBackupName
set /a BAKN+=1
set "BACKUP=%USERPROFILE%\Explorer-Settings-Previous-%BAKN%.reg"
goto :FindBackupName
:BackupNameFound
set "BACKUP_OK=1"
set "BACKUP_INCOMPLETE=0"
rem Read the state of all eight values first, distinguishing "does not
rem exist" from "exists but cannot be read": a plain reg query failure
rem cannot tell those apart, and recording an unreadable value as
rem deleted would make Undo delete a value that was really there. The
rem .NET registry API can tell (missing returns nothing, denied access
rem throws). Anything not proven absent/present is treated as unreadable.
for /f "tokens=1,2" %%A in ('powershell -NoProfile -Command "function S($k,$n){ try { $key=[Microsoft.Win32.Registry]::CurrentUser.OpenSubKey($k,$false); if($null -eq $key){ return 'absent' }; try { if($key.GetValueNames() -contains $n){ return 'present' }; return 'absent' } finally { $key.Close() } } catch { return 'unreadable' } }; $adv='Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced'; $exp='Software\Microsoft\Windows\CurrentVersion\Explorer'; foreach($n in @('LaunchTo','UseCompactMode','AutoCheckSelect','HideFileExt','Hidden')){ $n + ' ' + (S $adv $n) }; foreach($n in @('ShowRecent','ShowFrequent','ShowCloudFilesInQuickAccess')){ $n + ' ' + (S $exp $n) }" 2^>nul') do set "REGSTATE_%%A=%%B"
>"%BACKUP%" echo Windows Registry Editor Version 5.00
if errorlevel 1 set "BACKUP_OK=0"
if not exist "%BACKUP%" set "BACKUP_OK=0"
if not "%BACKUP_OK%"=="1" goto :BackupSaveFailed
>>"%BACKUP%" echo.
if errorlevel 1 set "BACKUP_OK=0"
>>"%BACKUP%" echo [HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced]
if errorlevel 1 set "BACKUP_OK=0"
call :SavePrev "%ADV%" "LaunchTo"
call :SavePrev "%ADV%" "UseCompactMode"
call :SavePrev "%ADV%" "AutoCheckSelect"
call :SavePrev "%ADV%" "HideFileExt"
call :SavePrev "%ADV%" "Hidden"
>>"%BACKUP%" echo.
if errorlevel 1 set "BACKUP_OK=0"
>>"%BACKUP%" echo [HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer]
if errorlevel 1 set "BACKUP_OK=0"
call :SavePrev "%EXP%" "ShowRecent"
call :SavePrev "%EXP%" "ShowFrequent"
call :SavePrev "%EXP%" "ShowCloudFilesInQuickAccess"
if not "%BACKUP_OK%"=="1" goto :BackupSaveFailed
if "%BACKUP_INCOMPLETE%"=="1" goto :BackupIncomplete
echo.
echo   Previous values saved to:
echo     "%BACKUP%"
echo   Double-click that file later to undo exactly these settings.
goto :BackupSaveDone
:BackupIncomplete
echo.
echo   [WARNING] A previous value was not a plain DWORD/string, or could
echo             not be read, so the backup in "%BACKUP%" cannot restore
echo             every value exactly. See the ";" notes inside that file.
choice /c YN /n /m "  Continue without an exact undo for every value? [Y/N]: "
if not errorlevel 1 goto :AbortNoBackup
if errorlevel 2 goto :AbortNoBackup
goto :BackupSaveDone
:BackupSaveFailed
echo.
echo   [WARNING] Could not save the previous values to "%BACKUP%".
choice /c YN /n /m "  Continue without an undo file? [Y/N]: "
if not errorlevel 1 goto :AbortNoBackup
if errorlevel 2 goto :AbortNoBackup
goto :BackupSaveDone
:AbortNoBackup
echo.
echo   Cancelled. No settings were changed.
timeout /t 5 /nobreak >nul
if errorlevel 1 call :Sleep 5
exit /b 2
:BackupSaveDone

rem =====================================================================
rem  STEP 3 - Apply the File Explorer settings (exact values only)
rem =====================================================================
echo.
echo =====================================================================
echo   APPLYING FILE EXPLORER SETTINGS
echo =====================================================================
echo.

call :SetDword "%ADV%" "LaunchTo" 1 "Open File Explorer to: This PC"
echo.
call :SetDword "%EXP%" "ShowRecent" 0 "Show recently used files                [UNCHECKED]"
call :SetDword "%EXP%" "ShowFrequent" 0 "Show frequently used folders            [UNCHECKED]"
call :SetDword "%EXP%" "ShowCloudFilesInQuickAccess" 0 "Show files from Office.com              [UNCHECKED]"
echo.
call :SetDword "%ADV%" "UseCompactMode" 0 "Compact view                            [UNCHECKED]"
call :SetDword "%ADV%" "AutoCheckSelect" 1 "Item check boxes                        [CHECKED]"
call :SetDword "%ADV%" "HideFileExt" 0 "File name extensions                    [CHECKED]"
call :SetDword "%ADV%" "Hidden" 1 "Hidden items                            [CHECKED]"
echo.

if "%REG_FAIL%"=="0" (
    echo   Registry: all requested values were written successfully.
) else (
    echo   Registry WARNING: %REG_FAIL% value^(s^) could not be written.
)

rem =====================================================================
rem  STEP 4 - Restart File Explorer so the changes take effect.
rem  taskkill (filtered to this session only) closes this session's
rem  Explorer windows and interrupts file operations; the user
rem  confirmed this in STEP 1. Skipped if no value could be written.
rem =====================================================================
if "%WRITE_OK%"=="0" (
    echo.
    echo   [WARNING] No setting could be written, so Explorer is NOT
    echo             restarted - your open windows stay as they are.
    goto :RestartDone
)
echo.
echo   Restarting File Explorer ^(open Explorer windows will close^)...

rem Only this session's Explorer may be killed - never another user's
rem or another session's shell, even when run as administrator. The
rem session id comes from this process itself (SESSIONNAME is not set
rem in every context, e.g. services or scheduled tasks). If the session
rem cannot be determined, Explorer is left alone rather than killed
rem without a filter.
set "MY_SESSION="
for /f "delims=" %%S in ('powershell -NoProfile -Command "(Get-Process -Id $PID).SessionId" 2^>nul') do set "MY_SESSION=%%S"
if not defined MY_SESSION (
    echo   [WARNING] Could not determine this session, so Explorer was
    echo             NOT restarted automatically. Sign out and back in,
    echo             or restart explorer.exe from Task Manager, to apply
    echo             the settings.
    set "REG_FAIL=1"
    goto :RestartDone
)

taskkill /f /im explorer.exe /fi "session eq %MY_SESSION%" >nul 2>&1
call :Sleep 2

tasklist /fi "imagename eq explorer.exe" /fi "session eq %MY_SESSION%" /nh 2>nul | find /i "explorer.exe" >nul
if errorlevel 1 (
    start "" "%SystemRoot%\explorer.exe"
    call :Sleep 3
)

tasklist /fi "imagename eq explorer.exe" /fi "session eq %MY_SESSION%" /nh 2>nul | find /i "explorer.exe" >nul
if errorlevel 1 (
    echo   [WARNING] File Explorer did not restart automatically.
    echo             Open Task Manager ^(Ctrl+Shift+Esc^) and start explorer.exe.
    set "REG_FAIL=1"
) else (
    echo   File Explorer restarted successfully.
)
:RestartDone

rem =====================================================================
rem  STEP 5 - Success message, fixed 5 second wait, automatic close
rem =====================================================================
echo.
echo =====================================================================
if "%REG_FAIL%"=="0" (
    echo   SUCCESS - the File Explorer settings have been applied.
) else (
    echo   FINISHED WITH WARNINGS - please review the messages above.
)
echo =====================================================================
echo.
echo   This window will close automatically in 5 seconds...
timeout /t 5 /nobreak >nul
if errorlevel 1 call :Sleep 5
if "%REG_FAIL%"=="0" exit /b 0
exit /b 1


rem =====================================================================
rem  SUBROUTINES
rem =====================================================================

:SavePrev
rem %1 = registry key   %2 = value name
rem Appends the current DWORD to the backup .reg file, a deletion entry
rem ("Name"=-) only if the value is proven not to exist yet, or a ";"
rem note plus BACKUP_INCOMPLETE if it exists but could not be read (so
rem Undo never deletes a value that was really there, and the user is
rem asked before anything changes).
set "PREV="
set "PREV_TYPE="
set "PREV_STATE=unreadable"
call set "PREV_STATE=%%REGSTATE_%~2%%"
if "%PREV_STATE%"=="absent" (
    >>"%BACKUP%" echo "%~2"=-
    if errorlevel 1 set "BACKUP_OK=0"
    exit /b 0
)
if not "%PREV_STATE%"=="present" (
    set "BACKUP_INCOMPLETE=1"
    >>"%BACKUP%" echo ; "%~2" could not be read and was NOT saved exactly
    if errorlevel 1 set "BACKUP_OK=0"
    exit /b 0
)
reg query "%~1" /v "%~2" >nul 2>&1
if errorlevel 1 (
    set "BACKUP_INCOMPLETE=1"
    >>"%BACKUP%" echo ; "%~2" could not be read and was NOT saved exactly
    if errorlevel 1 set "BACKUP_OK=0"
    exit /b 0
)
for /f "tokens=1,2*" %%A in ('reg query "%~1" /v "%~2" 2^>nul') do (
    if /i "%%A"=="%~2" (
        set "PREV_TYPE=%%B"
        set "PREV=%%C"
    )
)
if not defined PREV_TYPE (
    set "BACKUP_INCOMPLETE=1"
    >>"%BACKUP%" echo ; "%~2" could not be read and was NOT saved exactly
    if errorlevel 1 set "BACKUP_OK=0"
    exit /b 0
)
if /i "%PREV_TYPE%"=="REG_SZ" (
    set "ESC="
    if defined PREV set "ESC=%PREV:\=\\%"
    if defined ESC set "ESC=%ESC:"=\"%"
    rem Print through delayed expansion only, so quotes/ampersands in
    rem the previous string value stay inert text in the .reg file
    rem and can never break out into a command.
    set "ESC_WRITE_ERR=0"
    setlocal EnableDelayedExpansion
    >>"%BACKUP%" echo "%~2"="!ESC!"
    if errorlevel 1 set "ESC_WRITE_ERR=1"
    endlocal & set "ESC_WRITE_ERR=%ESC_WRITE_ERR%"
    if "%ESC_WRITE_ERR%"=="1" set "BACKUP_OK=0"
    exit /b 0
)
if /i not "%PREV_TYPE%"=="REG_DWORD" (
    set "BACKUP_INCOMPLETE=1"
    >>"%BACKUP%" echo ; "%~2" had type %PREV_TYPE% and was NOT saved exactly
    if errorlevel 1 set "BACKUP_OK=0"
    exit /b 0
)
set "HEX=%PREV:~2%"
:SavePrevPad
if not "%HEX:~7,1%"=="" goto :SavePrevWrite
set "HEX=0%HEX%"
goto :SavePrevPad
:SavePrevWrite
>>"%BACKUP%" echo "%~2"=dword:%HEX%
if errorlevel 1 set "BACKUP_OK=0"
exit /b 0

:SetDword
rem %1 = registry key   %2 = value name   %3 = DWORD data   %4 = label
rem Success is only claimed after reading the value back and finding
rem exactly the DWORD that was written (reg add reporting success is
rem not treated as proof on its own).
reg add "%~1" /v "%~2" /t REG_DWORD /d %~3 /f >nul 2>&1
if errorlevel 1 goto :SetDwordFail
set "GOT="
for /f "tokens=1,2,3" %%A in ('reg query "%~1" /v "%~2" 2^>nul') do (
    if /i "%%A"=="%~2" set "GOT=%%C"
)
if /i not "%GOT%"=="0x%~3" goto :SetDwordFail
echo   [ OK ] %~4
set /a WRITE_OK+=1
exit /b 0
:SetDwordFail
echo   [FAIL] %~4
set /a REG_FAIL+=1
exit /b 0

:Sleep
rem %1 = seconds to wait; independent of stdin redirection
if "%~1"=="" exit /b 0
set /a "_PING_COUNT=%~1+1"
ping 127.0.0.1 -n %_PING_COUNT% >nul 2>&1
exit /b 0
