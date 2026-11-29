# Generates the SVG icons and banner in assets/. Run: powershell -File assets/make_icons.ps1
$here = $PSScriptRoot
$icons = Join-Path $here 'icons'
New-Item -ItemType Directory -Force $icons | Out-Null
$W = 'fill="none" stroke="#fff" stroke-width="6" stroke-linecap="round" stroke-linejoin="round"'
$DEFS = [ordered]@{
  'agent-charter'    = @('#4F46E5', "<path d=`"M64 24 L96 36 V66 C96 86 82 98 64 106 C46 98 32 86 32 66 V36 Z`" $W/><path d=`"M48 64 L60 76 L82 52`" $W/>")
  'bi-agent'         = @('#F59E0B', "<path d=`"M30 98 H98`" $W/><rect x=`"36`" y=`"64`" width=`"12`" height=`"28`" $W/><rect x=`"58`" y=`"44`" width=`"12`" height=`"48`" $W/><rect x=`"80`" y=`"30`" width=`"12`" height=`"62`" $W/>")
  'snowflake-de'     = @('#0EA5E9', "<path d=`"M64 24 V104 M29 44 L99 84 M29 84 L99 44`" $W/><path d=`"M54 28 L64 38 L74 28 M54 100 L64 90 L74 100`" $W/>")
  'pipeline-de'      = @('#10B981', "<circle cx=`"32`" cy=`"64`" r=`"10`" $W/><circle cx=`"96`" cy=`"40`" r=`"10`" $W/><circle cx=`"96`" cy=`"88`" r=`"10`" $W/><path d=`"M42 62 L86 42 M42 66 L86 86`" $W/>")
  'fabric-ops'       = @('#0D9488', "<circle cx=`"64`" cy=`"64`" r=`"16`" $W/><path d=`"M64 24 V38 M64 90 V104 M24 64 H38 M90 64 H104 M36 36 L46 46 M82 82 L92 92 M92 36 L82 46 M46 82 L36 92`" $W/>")
  'power-automate'   = @('#7C3AED', "<path d=`"M72 22 L38 70 H62 L54 106 L90 56 H66 Z`" $W/>")
  'nlq-model'        = @('#EC4899', "<path d=`"M26 34 H102 V82 H62 L44 100 V82 H26 Z`" $W/><path d=`"M54 52 C54 44 74 44 74 54 C74 62 64 60 64 70 M64 76 V76.5`" $W/>")
  'agent-office'     = @('#F43F5E', "<path d=`"M64 24 L100 44 V84 L64 104 L28 84 V44 Z M28 44 L64 64 L100 44 M64 64 V104`" $W/>")
  'agent-maintainer' = @('#64748B', "<circle cx=`"56`" cy=`"56`" r=`"26`" $W/><path d=`"M76 76 L102 102`" $W/><path d=`"M44 56 L53 65 L69 47`" $W/>")
}
$utf8 = New-Object System.Text.UTF8Encoding($false)
foreach ($n in $DEFS.Keys) {
  $col = $DEFS[$n][0]; $glyph = $DEFS[$n][1]
  $svg = "<svg xmlns=`"http://www.w3.org/2000/svg`" width=`"128`" height=`"128`" viewBox=`"0 0 128 128`" role=`"img`" aria-label=`"$n`"><rect width=`"128`" height=`"128`" rx=`"28`" fill=`"$col`"/>$glyph</svg>"
  [IO.File]::WriteAllText((Join-Path $icons "$n.svg"), $svg, $utf8)
}
$cell = 96; $gap = 16; $count = $DEFS.Count; $width = $count * $cell + ($count + 1) * $gap
$mid = $width / 2
$b = "<svg xmlns=`"http://www.w3.org/2000/svg`" width=`"$width`" height=`"220`" viewBox=`"0 0 $width 220`" role=`"img`" aria-label=`"agent-plugin-kit banner`"><rect width=`"$width`" height=`"220`" rx=`"20`" fill=`"#0F172A`"/>"
$b += "<text x=`"$mid`" y=`"62`" text-anchor=`"middle`" font-family=`"Segoe UI, Arial, sans-serif`" font-size=`"34`" font-weight=`"700`" fill=`"#F8FAFC`">agent-plugin-kit</text>"
$b += "<text x=`"$mid`" y=`"92`" text-anchor=`"middle`" font-family=`"Segoe UI, Arial, sans-serif`" font-size=`"16`" fill=`"#94A3B8`">A multi-agent data &amp; analytics plugin system for any organisation</text>"
$i = 0
foreach ($n in $DEFS.Keys) {
  $x = $gap + $i * ($cell + $gap); $s = ($cell / 128).ToString([Globalization.CultureInfo]::InvariantCulture)
  $b += "<g transform=`"translate($x,112) scale($s)`"><rect width=`"128`" height=`"128`" rx=`"28`" fill=`"$($DEFS[$n][0])`"/>$($DEFS[$n][1])</g>"
  $i++
}
[IO.File]::WriteAllText((Join-Path $here 'banner.svg'), $b + '</svg>', $utf8)
"icons: $count"


