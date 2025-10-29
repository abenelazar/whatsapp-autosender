@echo off
echo WhatsApp Automation Tool
echo =======================
echo.

REM Check if Go is installed
where go >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Error: Go is not installed or not in PATH
    echo Please install Go from https://golang.org/dl/
    pause
    exit /b 1
)

REM Build the application
echo Building application...
go build
if %ERRORLEVEL% NEQ 0 (
    echo Error: Build failed
    pause
    exit /b 1
)

echo Build successful!
echo.
echo Starting WhatsApp Automation...
echo.

REM Run the application
whatsapp-automation.exe

pause
