@echo off
pushd "%~dp0.."
if errorlevel 1 exit /b 1

".venv\Scripts\mpremote.exe" fs --recursive cp src\. :. + reset
set "result=%errorlevel%"

popd
exit /b %result%