@echo off
setlocal enabledelayedexpansion

:: Paths
set "REPO=%~dp0"
set "DESTDIR=%APPDATA%\Code\User"
set "FILES=settings.json keybindings.json"

:: Checks
if not exist "%DESTDIR%" (
    echo VS Code User directory not found: "%DESTDIR%"
    echo Please start VS Code once or adjust the path in this script.
    exit /b 1
)

:: See if anything exists already
set "NEED_PROMPT=0"
for %%F in (%FILES%) do (
    if exist "%DESTDIR%\%%F" set "NEED_PROMPT=1"
)

if "%NEED_PROMPT%"=="1" (
    echo Existing VS Code config files found in "%DESTDIR%".
    set /p "ANS=Replace them with symlinks (backups will be stored here)? [y/N]: "
    if /i not "!ANS!"=="y" (
        echo Aborted.
        exit /b 0
    )
)

for %%F in (%FILES%) do call :LINK_ONE "%%F"
echo Done.
exit /b 0

:LINK_ONE
set "FNAME=%~1"
set "SRC=%REPO%%FNAME%"
set "DEST=%DESTDIR%\%FNAME%"

if not exist "%SRC%" (
    echo Skipping %FNAME% - not in repo.
    goto :eof
)

:: If dest is already a symlink to the correct target, skip
set "LINKTARGET="
for /f "usebackq delims=" %%T in (`powershell -NoProfile -Command "(Get-Item -LiteralPath '%DEST%' -ErrorAction SilentlyContinue).Target"`) do set "LINKTARGET=%%T"
if /i "!LINKTARGET!"=="%SRC%" (
    echo %FNAME% already linked; skipping.
    goto :eof
)

:: Backup existing file if it exists
if exist "%DEST%" (
    call :BACKUP_FILE
    del /f /q "%DEST%" >nul 2>&1
)

:: Create symlink
:: Important: Escape the arrow ^> so it prints instead of redirecting to the file
echo Linking "%DEST%" -^> "%SRC%"
mklink "%DEST%" "%SRC%" >nul
if errorlevel 1 (
    echo Failed to create symlink for %FNAME%. Try running as Administrator or enable Developer Mode.
)
goto :eof

:BACKUP_FILE
set "BACKUP=%REPO%%FNAME%.old"
if not exist "!BACKUP!" goto :dobackup

set /a N=1
:bkloop
set "TEST=%REPO%%FNAME%.old!N!"
if exist "!TEST!" (
    set /a N+=1
    goto :bkloop
)
set "BACKUP=!TEST!"
:dobackup
echo Backing up "%DEST%" to "!BACKUP!"
copy /y "%DEST%" "!BACKUP!" >nul
goto :eof
