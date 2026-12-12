# Space Wallpapers installer for Lively Wallpaper (Windows)
# https://sergelenger-ui.github.io/space-wallpapers/
#
# Usage (PowerShell):
#   $img='orion'; irm https://sergelenger-ui.github.io/space-wallpapers/install.ps1 | iex
#
# What it does:
#   1. Installs Lively Wallpaper (rocksdanister) with winget if it is not installed yet.
#   2. Downloads the chosen wallpaper package from this site into Lively's library.
#   3. Backs up Lively's WallpaperLayout.json and Settings.json, sets the new wallpaper
#      on every screen and turns on mouse input (Wallpaper Input = Mouse).
#   4. Restarts Lively.
# It changes nothing else on your computer.

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Site = 'https://sergelenger-ui.github.io/space-wallpapers'
$Valid = @('orion', 'carina', 'milkyway', 'lmc', 'fornax')

$Id = if ($img) { "$img".ToLower().Trim() } else { 'orion' }
if ($Valid -notcontains $Id) { Write-Host "Unknown image '$Id'. Use one of: $($Valid -join ', ')" -ForegroundColor Red; return }

function Say($text, $color = 'Cyan') { Write-Host "  $text" -ForegroundColor $color }
Write-Host ''
Write-Host '  Space Wallpapers for Lively' -ForegroundColor White
Write-Host ''

# ---------- 1. Find or install Lively ----------
function Find-Lively {
  $pkg = Get-AppxPackage -Name '*rocksdanister.LivelyWallpaper*' -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($pkg) {
    $data = Join-Path $env:LOCALAPPDATA "Packages\$($pkg.PackageFamilyName)\LocalCache\Local\Lively Wallpaper"
    $appId = ($pkg | Get-AppxPackageManifest).Package.Applications.Application | Select-Object -First 1 -ExpandProperty Id
    return @{ Kind = 'store'; Data = $data; Start = "shell:AppsFolder\$($pkg.PackageFamilyName)!$appId" }
  }
  $exe = Join-Path $env:LOCALAPPDATA 'Programs\Lively Wallpaper\Lively.exe'
  if (Test-Path $exe) {
    return @{ Kind = 'installer'; Data = (Join-Path $env:LOCALAPPDATA 'Lively Wallpaper'); Start = $exe }
  }
  return $null
}

$lively = Find-Lively
if (-not $lively) {
  Say 'Lively Wallpaper is not installed. Installing it with winget...'
  if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Say 'winget is not available. Please install Lively from the Microsoft Store, then run this command again.' Yellow
    Start-Process 'ms-windows-store://pdp/?ProductId=9NTM2QC6QWS7'
    return
  }
  winget install --id rocksdanister.LivelyWallpaper --exact --accept-package-agreements --accept-source-agreements
  $lively = Find-Lively
  if (-not $lively) { Say 'Lively was not found after installing. Please install it from the Microsoft Store and try again.' Red; return }
}
Say "Lively found ($($lively.Kind) version)." Green

function Stop-Lively {
  Get-Process -Name 'Lively*' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
  Start-Sleep -Seconds 2
}
function Start-Lively { Start-Process $lively.Start }

# First run creates Lively's data folder
$layoutFile = Join-Path $lively.Data 'WallpaperLayout.json'
$settingsFile = Join-Path $lively.Data 'Settings.json'
if (-not (Test-Path (Join-Path $lively.Data 'Library'))) {
  Say 'Starting Lively for the first time...'
  Start-Lively
  for ($i = 0; $i -lt 30 -and -not (Test-Path (Join-Path $lively.Data 'Library')); $i++) { Start-Sleep -Seconds 1 }
  Start-Sleep -Seconds 3
}

# ---------- 2. Download the wallpaper into Lively's library ----------
$libDir = Join-Path $lively.Data 'Library\wallpapers'
New-Item -ItemType Directory -Force -Path $libDir | Out-Null
$folderName = "space-wallpaper-$Id"
$target = Join-Path $libDir $folderName
$zip = Join-Path $env:TEMP "$folderName.zip"
Say "Downloading '$Id'..."
Invoke-WebRequest -Uri "$Site/packages/$Id.zip" -OutFile $zip -UseBasicParsing

Stop-Lively
if (Test-Path $target) { Remove-Item $target -Recurse -Force }
Expand-Archive -Path $zip -DestinationPath $target -Force
Remove-Item $zip -Force -ErrorAction SilentlyContinue
Say 'Added to your Lively library.' Green

# ---------- 3. Set it as the wallpaper and turn on mouse input ----------
$utf8 = New-Object System.Text.UTF8Encoding $false
# Lively stores paths as seen from inside the app (the Store version redirects this folder)
$livelyPath = Join-Path $env:LOCALAPPDATA "Lively Wallpaper\Library\wallpapers\$folderName"
$applied = $false

if (Test-Path $layoutFile) {
  Copy-Item $layoutFile "$layoutFile.backup" -Force
  $layout = @((Get-Content $layoutFile -Raw | ConvertFrom-Json) | ForEach-Object { $_ })
  if ($layout.Count -gt 0) {
    foreach ($l in $layout) { $l.LivelyInfoPath = $livelyPath }
    [IO.File]::WriteAllText($layoutFile, (ConvertTo-Json -InputObject $layout -Depth 10), $utf8)
    $applied = $true
  }
}

if (Test-Path $settingsFile) {
  Copy-Item $settingsFile "$settingsFile.backup" -Force
  $s = Get-Content $settingsFile -Raw
  if ($s -match '"InputForward"\s*:\s*\d+') {
    $s = $s -replace '"InputForward"\s*:\s*\d+', '"InputForward": 1'
    [IO.File]::WriteAllText($settingsFile, $s, $utf8)
  }
}

# ---------- 4. Restart Lively ----------
Start-Lively
Write-Host ''
if ($applied) {
  Say 'Done! In a few seconds the new wallpaper appears on your desktop.' Green
  Say 'Minimise windows (Win+D) and click an empty spot to zoom in.' Green
} else {
  Say 'The wallpaper is in your Lively library. Open Lively and click it to apply.' Yellow
  Say 'Then turn on: Settings > Wallpaper > Wallpaper Input > Mouse.' Yellow
}
Say 'Controls: click = zoom in, double-click = zoom out, drag = move, hold = whole image.' Gray
Write-Host ''
