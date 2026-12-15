function New-Donut([object[]]$segs, [string]$group) {
  $total = 0
  foreach ($s in $segs) { $total += $s[1] }
  $off = 0.0
  $svg = '<svg viewBox="0 0 42 42" class="donut-svg" role="img" aria-label="Donut chart"><g transform="rotate(-90 21 21)"><circle cx="21" cy="21" r="15.9" fill="none" style="stroke:var(--line)" stroke-width="5"/>'
  foreach ($s in $segs) {
    $key = if ($s.Count -ge 4) { $s[3] } else { $s[0] }
    $p = [math]::Round($s[1] * 100 / $total, 2)
    $svg += '<circle class="seg" data-pick="' + $group + '" data-value="' + $key + '" cx="21" cy="21" r="15.9" fill="none" style="stroke:' + $s[2] + '" stroke-width="5" pathLength="100" stroke-dasharray="' + $p + ' ' + (100 - $p) + '" stroke-dashoffset="' + (-$off) + '"/>'
    $off += $p
  }
  $svg += '</g><text x="21" y="22.5" text-anchor="middle" class="donut-total">' + $total + '</text></svg>'
  $legend = '<div class="legend-list">'
  foreach ($s in $segs) {
    $key = if ($s.Count -ge 4) { $s[3] } else { $s[0] }
    $legend += '<div class="legend-item" data-pick="' + $group + '" data-value="' + $key + '"><span class="dot" style="background:' + $s[2] + '"></span><span class="lbl">' + $s[0] + '</span><b>' + $s[1] + '</b></div>'
  }
  $legend += '</div>'
  return '<div class="donut-wrap">' + $svg + $legend + '</div>'
}
