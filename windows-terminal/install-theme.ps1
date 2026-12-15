# Adds the Inkwell Ember and Inkwell Moss window themes (tab bar, tabs, window frame)
# to the Windows Terminal settings.json, and selects Inkwell Moss.
# Windows Terminal does not load themes from fragments, so this edits settings.json.
# It makes a backup first and restores it if the result is not valid JSON.
$ErrorActionPreference = 'Stop'
$settings = Join-Path $env:LOCALAPPDATA 'Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json'
$selected = 'Inkwell Moss'

$text = Get-Content $settings -Raw
if ($text -match '"name":\s*"Inkwell (Ember|Moss)"\s*,\s*"window"') { "The Inkwell themes are already in settings.json. Nothing changed."; return }

$backup = "$settings.inkwell.bak"
Copy-Item $settings $backup -Force

function Get-ThemeJson([string]$name, [string]$accent) {
@"
        {
            "name": "$name",
            "window": { "applicationTheme": "dark", "useMica": false, "frame": "$accent", "unfocusedFrame": "#232427" },
            "tabRow": { "background": "#070708FF", "unfocusedBackground": "#070708FF" },
            "tab": { "background": "terminalBackground", "unfocusedBackground": "#070708FF", "showCloseButton": "hover" }
        },
"@
}
$themes = (Get-ThemeJson 'Inkwell Ember' '#E5484D') + "`n" + (Get-ThemeJson 'Inkwell Moss' '#4CC38A') + "`n"

$rx = [regex]'"themes"\s*:\s*\[\s*\r?\n'
if (-not $rx.IsMatch($text)) { throw 'Could not find the "themes" list in settings.json. Nothing changed.' }
$text = $rx.Replace($text, { param($m) $m.Value + $themes }, 1)

# Select the theme: change an existing top-level "theme", or add one before "themes"
if ($text -match '(?m)^    "theme"\s*:') {
  $text = [regex]::Replace($text, '(?m)^(    "theme"\s*:\s*)"[^"]*"', "`${1}`"$selected`"", 1)
} else {
  $text = ([regex]'(?m)^    "themes"\s*:').Replace($text, "    `"theme`": `"$selected`",`n    `"themes`":", 1)
}

Set-Content $settings $text -Encoding utf8NoBOM -NoNewline
try {
  $j = Get-Content $settings -Raw | ConvertFrom-Json
  "Added themes: " + (($j.themes | ForEach-Object name) -join ', ')
  "Selected theme: $($j.theme)"
  "Backup: $backup"
} catch {
  Copy-Item $backup $settings -Force
  throw "The result was not valid JSON. I restored the backup. $_"
}
