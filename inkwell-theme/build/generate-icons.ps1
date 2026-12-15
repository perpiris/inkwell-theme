# Generates the Inkwell icon themes: icons/*.svg and icon_themes/inkwell-icons.json.
# Run from any folder:  pwsh ./build/generate-icons.ps1
# The labels are drawn as paths, not as <text>, so they do not depend on fonts.

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$author = 'perpiris'

$page   = '#4a4c4f'   # page outline
$dim    = '#4a4c4f'   # folders such as bin, obj, node_modules
$chev   = '#6e7175'
$accent = @{ ember = '#e5484d'; moss = '#4cc38a' }

# Hues from the Inkwell palette
$c = @{
  violet = '#a99bc4'; violetHi = '#c8bedc'; blue = '#8fa6bd'; cyan = '#7fb7b5'
  sand = '#c2b4a3'; yellow = '#e0a458'; orange = '#e8834f'; green = '#4cc38a'
  red = '#e5484d'; text = '#d6d7d8'; muted = '#8d8e8e'
}

# A boxy stroke font on a 4 x 6 grid. Only M, L and Z with absolute "x,y" points.
$font = @{
  'A' = 'M0,6 L0,0 L4,0 L4,6 M0,3 L4,3'
  'B' = 'M0,0 L0,6 L4,6 L4,3 L0,3 M0,0 L3,0 L3,3'
  'C' = 'M4,0 L0,0 L0,6 L4,6'
  'D' = 'M0,0 L0,6 L3,6 L4,5 L4,1 L3,0 Z'
  'E' = 'M4,0 L0,0 L0,6 L4,6 M0,3 L3,3'
  'G' = 'M4,0 L0,0 L0,6 L4,6 L4,3 L2,3'
  'I' = 'M2,0 L2,6 M1,0 L3,0 M1,6 L3,6'
  'J' = 'M4,0 L4,6 L0,6 L0,4'
  'K' = 'M0,0 L0,6 M4,0 L0,3 L4,6'
  'L' = 'M0,0 L0,6 L4,6'
  'M' = 'M0,6 L0,0 L2,3 L4,0 L4,6'
  'N' = 'M0,6 L0,0 L4,6 L4,0'
  'O' = 'M0,0 L4,0 L4,6 L0,6 Z'
  'P' = 'M0,6 L0,0 L4,0 L4,3 L0,3'
  'Q' = 'M0,0 L4,0 L4,6 L0,6 Z M2.5,4.5 L4,6'
  'R' = 'M0,6 L0,0 L4,0 L4,3 L0,3 M2,3 L4,6'
  'S' = 'M4,0 L0,0 L0,3 L4,3 L4,6 L0,6'
  'T' = 'M0,0 L4,0 M2,0 L2,6'
  'X' = 'M0,0 L4,6 M4,0 L0,6'
  'Y' = 'M0,0 L2,3 L4,0 M2,3 L2,6'
  '#' = 'M1.3,0 L1.3,6 M2.7,0 L2.7,6 M0,2 L4,2 M0,4 L4,4'
  '@' = 'M3,4 L3,2 L1,2 L1,4 L4,4 L4,0 L0,0 L0,6 L4,6'
  '{' = 'M3,0 L2,0 L2,2.5 L1,3 L2,3.5 L2,6 L3,6'
  '}' = 'M1,0 L2,0 L2,2.5 L3,3 L2,3.5 L2,6 L1,6'
  '<' = 'M4,0 L0,3 L4,6'
  '>' = 'M0,0 L4,3 L0,6'
  '/' = 'M4,0 L0,6'
  '$' = 'M4,1 L0,1 L0,3 L4,3 L4,5 L0,5 M2,0 L2,6'
  '_' = 'M0,6 L4,6'
  '*' = 'M2,1 L2,5 M0.5,2 L3.5,4 M3.5,2 L0.5,4'
}

function Format-N([double]$v) { [math]::Round($v, 2).ToString([cultureinfo]::InvariantCulture) }

# Turns a label into one path, centered in the page.
function Get-LabelPath([string]$label) {
  $chars = $label.ToCharArray()
  $s = if ($chars.Count -eq 1) { 1.25 } else { 1.0 }
  $gap = 1.6
  $w = ($chars.Count * 4 + ($chars.Count - 1) * $gap) * $s
  $x0 = 12.25 - $w / 2
  $y0 = if ($chars.Count -eq 1) { 10.25 } else { 11 }
  $parts = for ($i = 0; $i -lt $chars.Count; $i++) {
    $g = $font[[string]$chars[$i]]
    if (-not $g) { throw "No glyph for '$($chars[$i])'" }
    $ox = $x0 + $i * (4 + $gap) * $s
    [regex]::Replace($g, '(-?[\d.]+),(-?[\d.]+)', {
      param($m)
      (Format-N ($ox + [double]$m.Groups[1].Value * $s)) + ',' + (Format-N ($y0 + [double]$m.Groups[2].Value * $s))
    })
  }
  $parts -join ' '
}

$pagePath = '<path d="M6 2.5h8l4.5 4.5v14.5H6z M14 2.5V7h4.5" fill="none" stroke="' + $page + '" stroke-width="1.4" stroke-linejoin="round"/>'

function New-FileSvg([string]$label, [string]$color) {
  $inner = if ($label) {
    '<path d="' + (Get-LabelPath $label) + '" fill="none" stroke="' + $color + '" stroke-width="1.5" stroke-linecap="square" stroke-linejoin="miter"/>'
  } else { '' }
  '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">' + $pagePath + $inner + '</svg>'
}

function New-ShapeSvg([string]$d, [string]$color) {
  '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">' + $pagePath +
  '<path d="' + $d + '" fill="none" stroke="' + $color + '" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/></svg>'
}

function New-FolderSvg([string]$color, [bool]$open) {
  if ($open) {
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M3 6.5h6l2 2h8.5V11H7l-3 8H3z" fill="none" stroke="' + $color + '" stroke-width="1.4" stroke-linejoin="round"/><path d="M7 11h15l-3 8H4z" fill="' + $color + '33" stroke="' + $color + '" stroke-width="1.4" stroke-linejoin="round"/></svg>'
  } else {
    '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M3 6.5h6l2 2h10v11H3z" fill="' + $color + '26" stroke="' + $color + '" stroke-width="1.4" stroke-linejoin="round"/></svg>'
  }
}

# File icons: key = label and color
$labelled = [ordered]@{
  csharp = @('C#', $c.violet);   razor = @('@', $c.violetHi);  dotnet = @('PR', $c.violet)
  solution = @('SL', $c.violet); json = @('{}', $c.sand);      yaml = @('Y', $c.cyan)
  typescript = @('TS', $c.blue); javascript = @('JS', $c.yellow); html = @('<>', $c.orange)
  css = @('#', $c.blue);         markdown = @('M', $c.text);   docker = @('D', $c.blue)
  git = @('G', $c.orange);       sql = @('SQ', $c.cyan);       powershell = @('>_', $c.blue)
  shell = @('$', $c.green);      toml = @('T', $c.sand);       xml = @('X', $c.cyan)
  env = @('E', $c.yellow);       license = @('LI', $c.text);   log = @('LG', $c.muted)
  config = @('*', $c.muted);     test = @('T', $c.green)
}
# File icons drawn as shapes
$shapes = [ordered]@{
  image   = @('M8.5 18.5l3-4 2 2.5 1.5-2 2 3.5z M10.5 11.2h.01', $c.green)
  lock    = @('M9 14h6.5v5H9z M10.3 14v-1.8a2 2 0 0 1 3.9 0V14', $c.muted)
  text    = @('M9 11h6.5 M9 14h6.5 M9 17h4', $c.muted)
}

$suffixes = [ordered]@{
  cs = 'csharp'; csx = 'csharp'; cshtml = 'razor'; razor = 'razor'
  csproj = 'dotnet'; fsproj = 'dotnet'; vbproj = 'dotnet'; props = 'dotnet'; targets = 'dotnet'
  sln = 'solution'; slnx = 'solution'
  json = 'json'; jsonc = 'json'; json5 = 'json'
  yml = 'yaml'; yaml = 'yaml'
  ts = 'typescript'; tsx = 'typescript'; mts = 'typescript'; cts = 'typescript'
  'spec.ts' = 'test'; 'test.ts' = 'test'; 'spec.js' = 'test'; 'test.js' = 'test'
  js = 'javascript'; jsx = 'javascript'; mjs = 'javascript'; cjs = 'javascript'
  html = 'html'; htm = 'html'
  css = 'css'; scss = 'css'; sass = 'css'; less = 'css'
  md = 'markdown'; mdx = 'markdown'
  dockerfile = 'docker'
  sql = 'sql'
  ps1 = 'powershell'; psm1 = 'powershell'; psd1 = 'powershell'
  sh = 'shell'; bash = 'shell'; zsh = 'shell'; cmd = 'shell'; bat = 'shell'
  toml = 'toml'
  xml = 'xml'; xaml = 'xml'; config = 'xml'; resx = 'xml'
  env = 'env'
  log = 'log'
  lock = 'lock'
  png = 'image'; jpg = 'image'; jpeg = 'image'; gif = 'image'; webp = 'image'; svg = 'image'; ico = 'image'; bmp = 'image'
  txt = 'text'
  ini = 'config'; editorconfig = 'config'; cfg = 'config'; conf = 'config'
}
$stems = [ordered]@{
  'Dockerfile' = 'docker'; 'docker-compose.yml' = 'docker'; 'docker-compose.yaml' = 'docker'
  'compose.yml' = 'docker'; 'compose.yaml' = 'docker'; '.dockerignore' = 'docker'
  '.gitignore' = 'git'; '.gitattributes' = 'git'; '.gitmodules' = 'git'; '.gitkeep' = 'git'
  'LICENSE' = 'license'; 'LICENSE.md' = 'license'; 'LICENSE.txt' = 'license'
  '.env' = 'env'; '.env.local' = 'env'; '.env.development' = 'env'; '.env.production' = 'env'
  '.editorconfig' = 'config'; '.prettierrc' = 'config'; '.eslintrc' = 'config'
  'package-lock.json' = 'lock'; 'pnpm-lock.yaml' = 'lock'; 'yarn.lock' = 'lock'; 'packages.lock.json' = 'lock'
}
# Folders that hold generated or tool files get a dim icon
$dimDirs = 'bin','obj','node_modules','.git','.vs','.idea','.vscode','dist','out','.angular','.zed'

# Write the SVGs
$iconDir = Join-Path $root 'icons'
New-Item -ItemType Directory -Force $iconDir | Out-Null
function Write-Svg([string]$name, [string]$svg) {
  Set-Content -Path (Join-Path $iconDir "$name.svg") -Value $svg -Encoding utf8NoBOM -NoNewline
}
foreach ($k in $labelled.Keys) { Write-Svg $k (New-FileSvg $labelled[$k][0] $labelled[$k][1]) }
foreach ($k in $shapes.Keys) { Write-Svg $k (New-ShapeSvg $shapes[$k][0] $shapes[$k][1]) }
Write-Svg 'file' (New-FileSvg '' '')
Write-Svg 'folder-dim' (New-FolderSvg $dim $false)
Write-Svg 'folder-dim-open' (New-FolderSvg $dim $true)
Write-Svg 'chevron-right' ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M9.5 6.5l5.5 5.5-5.5 5.5" fill="none" stroke="' + $chev + '" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/></svg>')
Write-Svg 'chevron-down' ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path d="M6.5 9.5l5.5 5.5 5.5-5.5" fill="none" stroke="' + $chev + '" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"/></svg>')
foreach ($v in $accent.Keys) {
  Write-Svg "folder-$v" (New-FolderSvg $accent[$v] $false)
  Write-Svg "folder-$v-open" (New-FolderSvg $accent[$v] $true)
}

# Build the icon theme family
function New-IconTheme([string]$name, [string]$variant) {
  $fileIcons = [ordered]@{}
  foreach ($k in @($labelled.Keys) + @($shapes.Keys)) { $fileIcons[$k] = @{ path = "./icons/$k.svg" } }
  $fileIcons['default'] = @{ path = './icons/file.svg' }
  $fileIcons['file'] = @{ path = './icons/file.svg' }
  $named = [ordered]@{}
  foreach ($d in $dimDirs) { $named[$d] = [ordered]@{ collapsed = './icons/folder-dim.svg'; expanded = './icons/folder-dim-open.svg' } }
  [ordered]@{
    name = $name
    appearance = 'dark'
    directory_icons = [ordered]@{ collapsed = "./icons/folder-$variant.svg"; expanded = "./icons/folder-$variant-open.svg" }
    named_directory_icons = $named
    chevron_icons = [ordered]@{ collapsed = './icons/chevron-right.svg'; expanded = './icons/chevron-down.svg' }
    file_stems = $stems
    file_suffixes = $suffixes
    file_icons = $fileIcons
  }
}

$family = [ordered]@{
  '$schema' = 'https://zed.dev/schema/icon_themes/v0.3.0.json'
  name = 'Inkwell Icons'
  author = $author
  themes = @(
    (New-IconTheme 'Inkwell Ember Icons' 'ember')
    (New-IconTheme 'Inkwell Moss Icons' 'moss')
  )
}
$out = Join-Path $root 'icon_themes/inkwell-icons.json'
New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
$family | ConvertTo-Json -Depth 10 | Set-Content -Path $out -Encoding utf8NoBOM
"Wrote $out and $((Get-ChildItem $iconDir -Filter *.svg).Count) SVG files"
