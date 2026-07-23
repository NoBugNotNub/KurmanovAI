# Publishes KurmanovAI Portable and adds it to your user PATH so "kurmanov"
# works from any terminal. Safe to re-run (idempotent): republishes the exe
# and only adds the PATH entry if it isn't already there.

$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$installDir = Join-Path $env:LOCALAPPDATA "KurmanovAIPortable"

Write-Host "Publishing kurmanov.exe to $installDir ..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $installDir | Out-Null
dotnet publish $scriptDir -c Release -r win-x64 --self-contained false -p:PublishSingleFile=true -o $installDir

if (-not (Test-Path (Join-Path $installDir "kurmanov.exe"))) {
    Write-Host "Publish did not produce kurmanov.exe — aborting before touching PATH." -ForegroundColor Red
    exit 1
}

$currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
$pathEntries = $currentPath -split ";" | Where-Object { $_ -ne "" }

if ($pathEntries -contains $installDir) {
    Write-Host "Already on PATH." -ForegroundColor Green
}
else {
    $newPath = ($currentPath.TrimEnd(";") + ";" + $installDir)
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "Added $installDir to your User PATH." -ForegroundColor Green
    Write-Host "Open a new terminal window for it to take effect, then run: kurmanov" -ForegroundColor Yellow
}
