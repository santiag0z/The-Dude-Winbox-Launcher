@echo off
setlocal enableextensions disabledelayedexpansion

:: Define .env file path in the same directory as the script
set "ENV_FILE=%~dp0.env"

if not exist "%ENV_FILE%" (
    echo [ERROR] .env file not found at: "%ENV_FILE%"
    echo [INFO] Create a .env file based on .env.example
    echo.
    pause
    exit /b 1
)

:: Read .env file ignoring comments (#) and blank lines
for /f "usebackq tokens=1,* delims==" %%A in ("%ENV_FILE%") do (
    set "KEY=%%A"
    set "VAL=%%B"
    if defined KEY (
        call :parse_line
    )
)

set "TARGET=%~1"

:: Validate if WINBOX_PATH is defined
if not defined WINBOX_PATH (
    echo [ERROR] The variable WINBOX_PATH is not defined in the .env file.
    pause
    exit /b 1
)

:: Remove quotes from WINBOX_PATH if present
set "WINBOX_PATH=%WINBOX_PATH:"=%"

if not exist "%WINBOX_PATH%" (
    echo [ERROR] Winbox executable not found at: "%WINBOX_PATH%"
    echo [INFO] Download the latest version from: https://mikrotik.com/download/winbox
    echo.
    pause
    exit /b 1
)

:: Launch Winbox with or without target arguments
if "%TARGET%"=="" (
    start "" "%WINBOX_PATH%"
) else (
    start "" "%WINBOX_PATH%" "%TARGET%" "%WINBOX_LOGIN%" "%WINBOX_PASSWORD%"
)

endlocal
exit /b 0

:: Subroutine for safe variable assignment
:parse_line
:: Ignore lines starting with #
if "%KEY:~0,1%"=="#" goto :eof
:: Strip quotes from keys and values to prevent command duplication
set "%KEY:"=%=%VAL:"=%"
goto :eof