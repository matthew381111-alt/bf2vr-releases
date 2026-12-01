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
  "$out = Join-Path $env:TEMP 'bf2vr_update_mod.ps1'; " ^
  "$ok = $false; " ^
  "try { $r = Invoke-RestMethod -Uri 'https://api.github.com/repos/matthew381111-alt/bf2vr-releases/releases/latest' -Headers @{'User-Agent'='BF2VR-Updater/2.0'} -TimeoutSec 20; " ^
  "      $a = $r.assets | Where-Object { $_.name -eq 'update-mod.ps1' } | Select-Object -First 1; " ^
  "      if ($a) { Invoke-WebRequest -UseBasicParsing -Uri $a.browser_download_url -OutFile $out -TimeoutSec 20; $ok = $true } } catch {}; " ^
  "if (-not $ok) { try { Invoke-WebRequest -UseBasicParsing -Uri 'https://github.com/matthew381111-alt/bf2vr-releases/releases/latest/download/update-mod.ps1' -OutFile $out -TimeoutSec 20 } " ^
  "  catch { Write-Host '[BF2VR] Failed to reach GitHub Releases:' $_.Exception.Message -ForegroundColor Red; exit 1 } }; " ^
  "& $out"
echo.
pause
