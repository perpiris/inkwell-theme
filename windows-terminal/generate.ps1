# Generates the Inkwell color schemes for Windows Terminal as a JSON fragment.
# Run:  pwsh ./windows-terminal/generate.ps1
# The colors are the same as the terminal colors in the Zed theme (build/generate.ps1).

$ErrorActionPreference = 'Stop'

$base = [ordered]@{
  background   = '#0C0C0E'
  foreground   = '#D6D7D8'
  black        = '#1A1B1E'; brightBlack   = '#4A4C4F'
  red          = '#E5484D'; brightRed     = '#F2777A'
  green        = '#4CC38A'; brightGreen   = '#8FD9A8'
  yellow       = '#E0A458'; brightYellow  = '#F0C48A'
  blue         = '#8FA6BD'; brightBlue    = '#B5C6D8'
  purple       = '#A99BC4'; brightPurple  = '#C8BEDC'
  cyan         = '#7FB7B5'; brightCyan    = '#A9D3D1'
  white        = '#C2C3C4'; brightWhite   = '#ECECED'
}

function New-Scheme([string]$name, [string]$cursor, [string]$selection) {
  $s = [ordered]@{ name = $name }
  foreach ($k in $base.Keys) { $s[$k] = $base[$k] }
  $s.cursorColor = $cursor
  $s.selectionBackground = $selection
  $s
}

$fragment = [ordered]@{
  schemes = @(
    (New-Scheme 'Inkwell Ember' '#E5484D' '#8F2F33')
    (New-Scheme 'Inkwell Moss'  '#4CC38A' '#2F7A57')
  )
}

$out = Join-Path $PSScriptRoot 'inkwell.json'
$fragment | ConvertTo-Json -Depth 5 | Set-Content $out -Encoding utf8NoBOM
"Wrote $out"
