# Generates themes/inkwell.json from one palette.
# Run from any folder:  pwsh ./build/generate.ps1
# Change colors here, then run the script again. Do not edit the JSON by hand.

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot

$author = 'perpiris'

# Neutrals taken from the wallpaper (graphite, slightly cool)
$n = @{
  deep      = '#070708'  # title bar, tab bar, status bar
  panel     = '#0a0a0c'
  editor    = '#0c0c0e'
  sub       = '#121214'
  line      = '#16171a'  # active line, element background
  raised    = '#1a1b1e'  # popups, subtle borders
  hover     = '#1f2023'
  border    = '#232427'
  strong    = '#2d2f32'
  disabled  = '#4a4c4f'  # line numbers
  placeholder = '#5c5e61'
  comment   = '#6e7175'
  muted     = '#8d8e8e'  # punctuation, muted text
  type      = '#a7a9ab'  # types, tags, attributes
  text      = '#d6d7d8'
  bright    = '#ececed'  # functions, keys
  sand      = '#c2b4a3'  # strings (the warm tint in the wallpaper)
  sandHi    = '#d8c7b3'
}

# Shared hues for status, git and terminal
$h = @{
  red    = '#e5484d'; redHi    = '#f2777a'; redLo    = '#8f2f33'
  green  = '#4cc38a'; greenHi  = '#8fd9a8'; greenLo  = '#2f7a57'
  yellow = '#e0a458'; yellowHi = '#f0c48a'; yellowLo = '#8c6738'
  orange = '#e8834f'
  blue   = '#8fa6bd'; blueHi   = '#b5c6d8'; blueLo   = '#5a6977'
  violet = '#a99bc4'; violetHi = '#c8bedc'; violetLo = '#6a617b'
  cyan   = '#7fb7b5'; cyanHi   = '#a9d3d1'; cyanLo   = '#507371'
  white  = '#c2c3c4'
}

function New-Highlight($color, $style = $null, $weight = $null) {
  $o = [ordered]@{ color = $color }
  if ($style)  { $o.font_style = $style }
  if ($weight) { $o.font_weight = $weight }
  $o
}

function New-Theme([string]$name, [string]$a, [string]$as, [string]$other) {
  $s = [ordered]@{}
  $s['background.appearance'] = 'opaque'

  # Surfaces
  $s['background'] = $n.deep
  $s['surface.background'] = $n.panel
  $s['elevated_surface.background'] = $n.raised
  $s['panel.background'] = $n.panel
  $s['title_bar.background'] = $n.deep
  $s['title_bar.inactive_background'] = $n.deep
  $s['status_bar.background'] = $n.deep
  $s['toolbar.background'] = $n.editor
  $s['tab_bar.background'] = $n.deep
  $s['tab.inactive_background'] = $n.deep
  $s['tab.active_background'] = $n.editor
  $s['drop_target.background'] = "${a}1a"
  $s['search.match_background'] = "${a}40"

  # Borders
  $s['border'] = $n.border
  $s['border.variant'] = $n.raised
  $s['border.focused'] = $a
  $s['border.selected'] = $a
  $s['border.disabled'] = $n.raised
  $s['border.transparent'] = '#00000000'
  $s['pane.focused_border'] = "${a}66"
  $s['pane_group.border'] = $n.border
  $s['panel.focused_border'] = $a

  # Elements
  $s['element.background'] = $n.line
  $s['element.hover'] = $n.hover
  $s['element.active'] = $n.strong
  $s['element.selected'] = $n.border
  $s['element.disabled'] = $n.sub
  $s['ghost_element.background'] = '#00000000'
  $s['ghost_element.hover'] = '#ffffff0d'
  $s['ghost_element.active'] = '#ffffff1a'
  $s['ghost_element.selected'] = '#ffffff14'
  $s['ghost_element.disabled'] = '#00000000'

  # Text and icons
  $s['text'] = $n.text
  $s['text.muted'] = $n.muted
  $s['text.placeholder'] = $n.placeholder
  $s['text.disabled'] = $n.disabled
  $s['text.accent'] = $a
  $s['link_text.hover'] = $a
  $s['icon'] = $n.text
  $s['icon.muted'] = $n.muted
  $s['icon.disabled'] = $n.disabled
  $s['icon.placeholder'] = $n.placeholder
  $s['icon.accent'] = $a

  # Scrollbar
  $s['scrollbar.thumb.background'] = '#ffffff14'
  $s['scrollbar.thumb.hover_background'] = '#ffffff26'
  $s['scrollbar.thumb.border'] = '#00000000'
  $s['scrollbar.track.background'] = '#00000000'
  $s['scrollbar.track.border'] = '#00000000'

  # Editor
  $s['editor.background'] = $n.editor
  $s['editor.foreground'] = $n.text
  $s['editor.gutter.background'] = $n.editor
  $s['editor.subheader.background'] = $n.sub
  $s['editor.active_line.background'] = $n.line
  $s['editor.highlighted_line.background'] = $n.line
  $s['editor.line_number'] = $n.disabled
  $s['editor.active_line_number'] = $n.bright
  $s['editor.invisible'] = $n.strong
  $s['editor.wrap_guide'] = $n.raised
  $s['editor.active_wrap_guide'] = $n.strong
  $s['editor.indent_guide'] = $n.raised
  $s['editor.indent_guide_active'] = $n.strong
  $s['panel.indent_guide'] = $n.raised
  $s['panel.indent_guide_hover'] = $n.strong
  $s['panel.indent_guide_active'] = $n.strong
  $s['editor.document_highlight.read_background'] = '#ffffff12'
  $s['editor.document_highlight.write_background'] = "${a}24"
  $s['editor.document_highlight.bracket_background'] = "${a}33"

  # Status and git: each has a color, a background and a border
  $status = [ordered]@{
    error = $h.red; warning = $h.yellow; success = $h.green; info = $h.blue
    hint = '#7f8a96'; created = $h.green; modified = $h.yellow; deleted = $h.red
    renamed = $h.blue; conflict = $h.orange; hidden = $n.placeholder
    ignored = $n.placeholder; unreachable = $n.comment; predictive = $n.comment
  }
  foreach ($k in $status.Keys) {
    $c = $status[$k]
    $s[$k] = $c
    $s["$k.background"] = "${c}1a"
    $s["$k.border"] = "${c}66"
  }

  # Terminal
  $s['terminal.background'] = $n.editor
  $s['terminal.ansi.background'] = $n.editor
  $s['terminal.foreground'] = $n.text
  $s['terminal.bright_foreground'] = $n.bright
  $s['terminal.dim_foreground'] = $n.muted
  $ansi = [ordered]@{
    black   = @($n.raised, $n.disabled, $n.editor)
    red     = @($h.red, $h.redHi, $h.redLo)
    green   = @($h.green, $h.greenHi, $h.greenLo)
    yellow  = @($h.yellow, $h.yellowHi, $h.yellowLo)
    blue    = @($h.blue, $h.blueHi, $h.blueLo)
    magenta = @($h.violet, $h.violetHi, $h.violetLo)
    cyan    = @($h.cyan, $h.cyanHi, $h.cyanLo)
    white   = @($h.white, $n.bright, $n.muted)
  }
  foreach ($k in $ansi.Keys) {
    $s["terminal.ansi.$k"] = $ansi[$k][0]
    $s["terminal.ansi.bright_$k"] = $ansi[$k][1]
    $s["terminal.ansi.dim_$k"] = $ansi[$k][2]
  }

  # Bracket colors (rainbow brackets) and collaborator colors. The first player is you.
  $s['accents'] = @($a, $h.blue, $n.sand, $h.violet, $h.cyan, $h.yellow)
  $s['players'] = @(
    foreach ($c in @($a, $h.blue, $h.yellow, $h.violet, $h.cyan, $n.sand, $other, $n.type)) {
      [ordered]@{ cursor = $c; background = $c; selection = "${c}3d" }
    }
  )

  # Syntax
  $s['syntax'] = [ordered]@{
    'keyword'                 = New-Highlight $a
    'preproc'                 = New-Highlight $a
    'boolean'                 = New-Highlight $as
    'number'                  = New-Highlight $as
    'constant'                = New-Highlight $as
    'label'                   = New-Highlight $as
    'variant'                 = New-Highlight $n.type
    'string'                  = New-Highlight $n.sand
    'string.escape'           = New-Highlight $as
    'string.regex'            = New-Highlight $n.sandHi
    'string.special'          = New-Highlight $n.sandHi
    'string.special.symbol'   = New-Highlight $as
    'text.literal'            = New-Highlight $n.sand
    'function'                = New-Highlight $n.bright
    'function.method'         = New-Highlight $n.bright
    'constructor'             = New-Highlight $n.type
    'type'                    = New-Highlight $n.type
    'enum'                    = New-Highlight $n.type
    'tag'                     = New-Highlight $n.type
    'attribute'               = New-Highlight $n.type
    'property'                = New-Highlight $n.bright
    'variable'                = New-Highlight $n.text
    'variable.special'        = New-Highlight $as 'italic'
    'embedded'                = New-Highlight $n.text
    'primary'                 = New-Highlight $n.text
    'operator'                = New-Highlight $n.muted
    'punctuation'             = New-Highlight $n.muted
    'punctuation.bracket'     = New-Highlight $n.muted
    'punctuation.delimiter'   = New-Highlight $n.muted
    'punctuation.special'     = New-Highlight $a
    'punctuation.list_marker' = New-Highlight $a
    'comment'                 = New-Highlight $n.comment 'italic'
    'comment.doc'             = New-Highlight '#7d8085' 'italic'
    'title'                   = New-Highlight $n.bright $null 700
    'emphasis'                = New-Highlight $n.text 'italic'
    'emphasis.strong'         = New-Highlight $n.bright $null 700
    'link_text'               = New-Highlight $a
    'link_uri'                = New-Highlight $n.sand
    'hint'                    = New-Highlight '#7f8a96' 'italic'
    'predictive'              = New-Highlight $n.placeholder 'italic'
  }

  [ordered]@{ name = $name; appearance = 'dark'; style = $s }
}

$family = [ordered]@{
  '$schema' = 'https://zed.dev/schema/themes/v0.2.0.json'
  name      = 'Inkwell'
  author    = $author
  themes    = @(
    (New-Theme 'Inkwell Ember' $h.red   $h.redHi   $h.green)
    (New-Theme 'Inkwell Moss'  $h.green $h.greenHi $h.red)
  )
}

$out = Join-Path $root 'themes/inkwell.json'
New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
$family | ConvertTo-Json -Depth 10 | Set-Content -Path $out -Encoding utf8NoBOM
"Wrote $out"
