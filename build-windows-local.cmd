@echo off
setlocal

cd /d "%~dp0"

set "ROOT=%CD%"
set "PATH=%ROOT%\.manual-rust\bin;%ROOT%\.tools\bun-windows-x64;%PATH%"
set "CARGO_HOME=%ROOT%\.cargo-home"
set "CARGO_NET_OFFLINE=true"
set "HTTP_PROXY="
set "HTTPS_PROXY="
set "ALL_PROXY="
set "GIT_HTTP_PROXY="
set "GIT_HTTPS_PROXY="

if not exist "%ROOT%\.manual-rust\bin\cargo.exe" (
  echo Missing portable Cargo at .manual-rust\bin\cargo.exe
  exit /b 1
)

if not exist "%ProgramFiles%\Microsoft Visual Studio\2022\Community\Common7\Tools\VsDevCmd.bat" (
  echo Missing Visual Studio 2022 Community build environment.
  exit /b 1
)

call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\Common7\Tools\VsDevCmd.bat" -arch=x64 -host_arch=x64
if errorlevel 1 exit /b %errorlevel%

"%ROOT%\.manual-rust\bin\cargo.exe" build --release --manifest-path src-tauri\Cargo.toml --jobs 1
if errorlevel 1 exit /b %errorlevel%

echo.
echo Windows exe:
echo %ROOT%\src-tauri\target\release\weixin-reader.exe
