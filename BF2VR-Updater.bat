@echo off
title BF2VR & Death Star: Outbreak - 1-Click Installer / Updater
echo ======================================================================
echo   BF2VR ^& Death Star: Outbreak - 1-Click Installer ^& Updater
echo ======================================================================
echo.
echo Fetching the latest updater from GitHub...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference = 'Stop'; " ^
  "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 -bor 3072; " ^
  "$url = 'https://github.com/matthew381111-alt/bf2vr-releases/releases/latest/download/update-mod.ps1'; " ^
  "$out = Join-Path $env:TEMP 'bf2vr_update_mod.ps1'; " ^
  "try { Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $out } " ^
  "catch { Write-Host '[BF2VR] Failed to reach GitHub Releases:' $_.Exception.Message -ForegroundColor Red; exit 1 }; " ^
  "& $out"
echo.
pause
