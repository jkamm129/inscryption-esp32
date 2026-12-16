@echo off
pushd "%~dp0.."
if errorlevel 1 exit /b 1

"./.venv/Scripts/esptool.exe" --chip esp32 --port COM3 erase_flash
set "result=%errorlevel%"

if %result% neq 0 (
    echo Failed to erase flash
    popd
    exit /b %result%
)

"./.venv/Scripts/esptool.exe" --baud 460800 write_flash 0x1000 "./firmware-binary/ESP32_GENERIC-20260824-v1.29.0.bin"
set "result=%errorlevel%"

if %result% neq 0 (
    echo Failed to write flash
    popd
    exit /b %result%
)

timeout 1

"./.venv/Scripts/mpremote.exe" fs cp -r src :. + reset
set "result=%errorlevel%"

if %result% neq 0 (
    echo Failed to copy files to device
    popd
    exit /b %result%
)