# Sets the Zed editor font to Iosevka. Makes a backup of settings.json first.
$ErrorActionPreference = 'Stop'
$settings = Join-Path $env:APPDATA 'Zed\settings.json'
$backup = "$settings.bak"
Copy-Item $settings $backup -Force
$old = '"buffer_font_family": "Cascadia Code",'
$new = '"buffer_font_family": "Iosevka",'
$text = Get-Content $settings -Raw
if (-not $text.Contains($old)) { throw "The line $old is not in $settings. Nothing changed." }
$text.Replace($old, $new) | Set-Content $settings -Encoding utf8NoBOM -NoNewline
"Changed buffer_font_family to Iosevka. Backup: $backup"
Select-String -Path $settings -Pattern 'buffer_font_family' | ForEach-Object { $_.Line.Trim() }
