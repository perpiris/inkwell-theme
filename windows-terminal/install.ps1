# Copies the Inkwell schemes into the Windows Terminal fragments folder.
# Windows Terminal loads them on its next start. Your settings.json is not changed.
$ErrorActionPreference = 'Stop'
$dest = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows Terminal\Fragments\Inkwell'
New-Item -ItemType Directory -Force $dest | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'inkwell.json') $dest -Force
"Installed: " + (Join-Path $dest 'inkwell.json')
