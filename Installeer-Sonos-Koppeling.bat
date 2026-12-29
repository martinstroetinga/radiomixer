@echo off
title Martin's Radio Mixer - Sonos Koppeling Installeren
echo.
echo ============================================================
echo   Martin's Radio Mixer - 1-Klik Sonos Koppeling (Windows)
echo ============================================================
echo.
echo Dit script doet automatisch:
echo   1. Installeert swyh-rs Sonos-streamer (v1.21.2)
echo   2. Zet optimale Sonos-instellingen (16-bit FLAC + auto-start)
echo   3. Activeert de "Sonos" 1-klik knop in de Radio Mixer (geen admin nodig!)
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "$appDir = Join-Path $env:LOCALAPPDATA 'MartinsRadioMixer';" ^
  "$swyhDir = Join-Path $appDir 'swyh-rs';" ^
  "New-Item -ItemType Directory -Force -Path $swyhDir | Out-Null;" ^
  "$exe = Join-Path $swyhDir 'swyh-rs.exe';" ^
  "$scriptDir = Split-Path -Parent '%~f0';" ^
  "$localFallback = Join-Path $scriptDir 'Sonos-Streamer\swyh-rs.exe';" ^
  "if (-not (Test-Path $exe)) {" ^
  "  if (Test-Path $localFallback) {" ^
  "    Write-Host 'Lokale swyh-rs gevonden, kopieren...';" ^
  "    Copy-Item -Force (Join-Path $scriptDir 'Sonos-Streamer\*') $swyhDir;" ^
  "  } else {" ^
  "    Write-Host 'Downloaden swyh-rs v1.21.2 van GitHub...';" ^
  "    $zip = Join-Path $swyhDir 'swyh-rs.zip';" ^
  "    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12;" ^
  "    Invoke-WebRequest -UseBasicParsing -Uri 'https://github.com/dheijl/swyh-rs/releases/download/1.21.2/swyh-rs-release.zip' -OutFile $zip;" ^
  "    Add-Type -AssemblyName System.IO.Compression.FileSystem;" ^
  "    [System.IO.Compression.ZipFile]::ExtractToDirectory($zip, $swyhDir);" ^
  "    Remove-Item -Force $zip;" ^
  "  }" ^
  "}" ^
  "$cfgDir = Join-Path $env:USERPROFILE '.swyh-rs';" ^
  "New-Item -ItemType Directory -Force -Path $cfgDir | Out-Null;" ^
  "$cfgPath = Join-Path $cfgDir 'config.toml';" ^
  "if (Test-Path $cfgPath) {" ^
  "  $c = Get-Content $cfgPath -Raw -Encoding UTF8;" ^
  "  $c = $c -replace 'bits_per_sample\s*=\s*\d+', 'bits_per_sample = 16';" ^
  "  $c = $c -replace 'inject_silence\s*=\s*false', 'inject_silence = true';" ^
  "  $c = $c -replace 'monitor_rms\s*=\s*false', 'monitor_rms = true';" ^
  "  $c = $c -replace 'auto_resume\s*=\s*false', 'auto_resume = true';" ^
  "  $c = $c -replace 'streaming_format\s*=\s*\"[^\"]+\"', 'streaming_format = \"Flac\"';" ^
  "  [System.IO.File]::WriteAllText($cfgPath, $c, (New-Object System.Text.UTF8Encoding($false)));" ^
  "}" ^
  "$handler = Join-Path $appDir 'sonos-handler.ps1';" ^
  "$lines = @(" ^
  "  'param([string]$Uri)'," ^
  "  '$exe = Join-Path $env:LOCALAPPDATA ''MartinsRadioMixer\swyh-rs\swyh-rs.exe'''," ^
  "  'if ($Uri -match ''^radiomixer-sonos://stop/?$'') {'," ^
  "  '  Stop-Process -Name ''swyh-rs'' -Force -ErrorAction SilentlyContinue'," ^
  "  '} elseif ($Uri -match ''^radiomixer-sonos://start/?$'') {'," ^
  "  '  if (-not (Get-Process -Name ''swyh-rs'' -ErrorAction SilentlyContinue)) {'," ^
  "  '    if (Test-Path $exe) { Start-Process -FilePath $exe -WorkingDirectory (Split-Path $exe) }'," ^
  "  '  }'," ^
  "  '}'" ^
  ");" ^
  "[System.IO.File]::WriteAllText($handler, ($lines -join [Environment]::NewLine), (New-Object System.Text.UTF8Encoding($false)));" ^
  "$regBase = 'HKCU:\Software\Classes\radiomixer-sonos';" ^
  "New-Item -Path $regBase -Force | Out-Null;" ^
  "Set-ItemProperty -Path $regBase -Name '(default)' -Value 'URL:Martin Radio Mixer Sonos Protocol';" ^
  "Set-ItemProperty -Path $regBase -Name 'URL Protocol' -Value '';" ^
  "New-Item -Path (Join-Path $regBase 'shell\open\command') -Force | Out-Null;" ^
  "$cmd = 'powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File \"' + $handler + '\" \"%1\"';" ^
  "Set-ItemProperty -Path (Join-Path $regBase 'shell\open\command') -Name '(default)' -Value $cmd;" ^
  "Write-Host '';" ^
  "Write-Host 'KLAAR! De 1-klik Sonos knop in Martin''s Radio Mixer werkt nu op deze pc!' -ForegroundColor Green;" ^
  "if (-not (Get-Process -Name 'swyh-rs' -ErrorAction SilentlyContinue)) { Start-Process -FilePath $exe -WorkingDirectory $swyhDir }"

echo.
echo Tip: Zet in swyh-rs 1x je Sonos-speaker op Play. Daarna hervat hij
echo voortaan automatisch zodra je in de webapp op "Start Sonos-stream" klikt!
echo.
pause
