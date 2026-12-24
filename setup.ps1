# Creates Seizo's Python environments. Safe to run again.
#   powershell -ExecutionPolicy Bypass -File setup.ps1 [-SkipNarrator]
param([switch]$SkipNarrator)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

foreach ($tool in "uv", "ffmpeg", "ffprobe") {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        Write-Host "$tool is not on PATH. Install it as the README describes, then open a new terminal." -ForegroundColor Red
        exit 1
    }
}

function Install-Environment([string]$Folder, [string]$Requirements) {
    if (-not (Test-Path "$Folder\Scripts\python.exe")) {
        uv venv --python 3.12 --seed $Folder
        if ($LASTEXITCODE) { exit 1 }
    }
    & "$Folder\Scripts\python.exe" -m pip install -r $Requirements
    if ($LASTEXITCODE) { Write-Host "Installing $Requirements failed." -ForegroundColor Red; exit 1 }
}

Install-Environment ".venv" "requirements.txt"
if (-not $SkipNarrator) { Install-Environment ".venv-narrator" "requirements\qwen.txt" }
Write-Host "`nDone. Next: .venv\Scripts\python tests\smoke_render.py" -ForegroundColor Green
