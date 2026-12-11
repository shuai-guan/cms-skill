@echo off
setlocal

set "BIN_DIR=%~dp0"
for %%I in ("%BIN_DIR%..") do set "TOOLS_DIR=%%~fI"
for %%I in ("%TOOLS_DIR%\..") do set "SKILL_ROOT=%%~fI"

set "GOARCH=amd64"
if /I "%PROCESSOR_ARCHITECTURE%"=="ARM64" set "GOARCH=arm64"
if /I "%PROCESSOR_ARCHITEW6432%"=="ARM64" set "GOARCH=arm64"

set "TARGET_BIN=%TOOLS_DIR%\bin-windows-%GOARCH%\nphub.exe"
if not exist "%TARGET_BIN%" (
  echo nphub: binary not found at "%TARGET_BIN%" 1>&2
  exit /b 1
)

if "%NPH_SKILL_ROOT%"=="" set "NPH_SKILL_ROOT=%SKILL_ROOT%"
"%TARGET_BIN%" %*
exit /b %ERRORLEVEL%
