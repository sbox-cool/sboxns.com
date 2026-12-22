@echo off
setlocal
title Network Storage server
call :locate
if exist "%ROOT%\config\server.toml" goto start

echo This installs the open-source s^&box Network Storage server on this PC.
echo It also gets a free https:// address, so players can reach it without router changes.
echo.
set "SBOX_NS_PROJECT="
set /p "SBOX_NS_PROJECT=Name of your game (Enter for My Game): "
if not defined SBOX_NS_PROJECT set "SBOX_NS_PROJECT=My Game"
if not defined SBOX_NS_TUNNEL set "SBOX_NS_TUNNEL=1"
powershell -NoProfile -Command "$ErrorActionPreference = 'Stop'; [Net.ServicePointManager]::SecurityProtocol = 'Tls12'; irm https://github.com/sbox-cool/sbox-network-storage-server/releases/latest/download/install.ps1 | iex"
if errorlevel 1 (
  echo.
  echo The installation did not finish. The reason is above. Help: https://sboxns.com/install/
  pause
  exit /b 1
)
call :locate
echo.
echo COPY THE PROJECT ID AND BOTH KEYS ABOVE NOW. The secret key is shown only once.
pause

:start
echo.
echo Starting the server. Keep this window open while people play.
echo To start it again later, open this file again.
echo.
"%ROOT%\sbox-ns.exe" start --config-dir "%ROOT%\config" --data-dir "%ROOT%\data"
echo.
echo The server stopped.
pause
exit /b

:locate
set "ROOT=%LOCALAPPDATA%\Programs\sbox-ns"
if not exist "%ROOT%\sbox-ns.exe" if exist "%ProgramFiles%\sbox-ns\sbox-ns.exe" set "ROOT=%ProgramFiles%\sbox-ns"
exit /b
