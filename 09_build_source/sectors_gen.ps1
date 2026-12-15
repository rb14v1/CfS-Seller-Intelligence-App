foreach ($sec in $sectorList) {
  $secAccts = @($accounts | Where-Object { $_.sector -eq $sec.name })
  $secIds = @($secAccts | ForEach-Object { $_.id })
  $secOpps = @($opps | Where-Object { $secIds -contains $_.acct })
  $exc = @($secOpps | Where-Object { $_.status -ne 'On track' })
  $inWindow = @($secAccts | Where-Object { $null -ne $_.days -and $_.days -le 90 })
  $atRisk = @($secAccts | Where-Object { $_.health -eq 'At risk' })
  $sumByCcy = @{}
  foreach ($o in $secOpps) { if (-not $sumByCcy.ContainsKey($o.ccy)) { $sumByCcy[$o.ccy] = 0 }; $sumByCcy[$o.ccy] += $o.value }
  $valueText = ($sumByCcy.Keys | ForEach-Object { Format-Value $_ $sumByCcy[$_] }) -join ' + '
  if ($valueText -eq '') { $valueText = 'None' }

  $oppRows = ''
  foreach ($o in ($secOpps | Sort-Object { $_.close })) {
    $acct = $accounts | Where-Object { $_.id -eq $o.acct } | Select-Object -First 1
    $oppRows += '<tr><td class="strong">OPP-' + $o.id + ' · ' + $o.stage + '</td><td>' + $acct.name + '</td><td>Test Seller ' + $acct.owner + '</td><td>' + (Format-Value $o.ccy $o.value) + '</td><td>' + $o.close + '</td><td><span class="pill ' + (Get-StatusPill $o.status) + '">' + $o.status + '</span></td></tr>' + "`n"
  }

  $renRows = ''
  foreach ($a in ($inWindow | Sort-Object { $_.days })) {
    $band = Get-BandInfo $a.days
    $renRows += '<tr><td class="strong">' + $a.name + '</td><td>Test Seller ' + $a.owner + '</td><td>' + $a.contractEnd + '</td><td><span class="pill ' + $band[1] + '">' + $a.days + '</span></td><td>' + $a.reminder + '</td></tr>' + "`n"
  }
  if ($inWindow.Count -eq 0) { $renRows = '<tr><td colspan="5">No renewals in the 90-day window for this sector</td></tr>' }

  $excList = if ($exc.Count -gt 0) { ($exc | ForEach-Object { 'OPP-' + $_.id + ' (' + $_.status + ')' }) -join ', ' } else { 'none' }
  $riskList = if ($atRisk.Count -gt 0) { ($atRisk | ForEach-Object { $_.name }) -join ', ' } else { 'none' }

  $secBody = @"
    <div class="row c1" data-roles="leader">
      <section class="panel">
        <div class="kpi-row">
          <div><div class="n">$valueText</div><div class="l">Open value, all sellers</div></div>
          <div><div class="n">$($exc.Count)</div><div class="l">Opportunities with an exception</div></div>
          <div><div class="n">$($inWindow.Count)</div><div class="l">Renewals in the 90-day window</div></div>
          <div><div class="n">$($secAccts.Count)</div><div class="l">Accounts in this sector</div></div>
        </div>
      </section>
    </div>
    <div class="row c1" data-roles="leader">
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Open opportunities ($($secOpps.Count))</h2><div class="sub">$($sec.note)</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Opportunity</th><th>Account</th><th>Owner</th><th>Value</th><th>Expected close</th><th>Status</th></tr></thead>
          <tbody>
$oppRows          </tbody>
        </table>
        </div>
      </section>
    </div>
    <div class="row c2" data-roles="leader">
      <section class="panel">
        <div class="phead"><div class="badge">&#8635;</div><div><h2>Renewals in the 90-day window ($($inWindow.Count))</h2><div class="sub">Reminder lead times: $($sec.reminder)</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Account</th><th>Owner</th><th>Contract end</th><th>Days</th><th>Reminder lead times</th></tr></thead>
          <tbody>
$renRows          </tbody>
        </table>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Sector insights</h2><div class="sub">Generated from the sector's accounts and opportunities</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Opportunities with an exception</span><span>$($exc.Count)</span></div>
          <div class="kv-row"><span>Exceptions</span><span>$excList</span></div>
          <div class="kv-row"><span>Renewals in the 90-day window</span><span>$($inWindow.Count)</span></div>
          <div class="kv-row"><span>Accounts at risk</span><span>$riskList</span></div>
          <div class="kv-row"><span>Budget and compliance</span><span>$($sec.note)</span></div>
        </div>
      </section>
    </div>
    <div class="row c1" data-roles="seller manager">
      <section class="panel">
        <div class="phead"><div class="badge">&#9888;</div><div><h2>Sector insights are for CCO, DCO and Admin</h2><div class="sub">Select View as: CCO, DCO or Admin in the profile menu</div></div></div>
      </section>
    </div>
"@

  $secPage = @"
<!doctype html>
<html lang="en-GB">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$($sec.name) insights (wireframe)</title>
<style>
$css
</style>
</head>
<body>
<div class="app">
$(Get-Shell -active '' -userName 'CCO / DCO / Admin' -userRole 'All sellers' -initials 'LD' -searchText 'Ask Copilot about this sector...')
  <div class="content">
    <div class="page-head">
      <div><h1>$($sec.name) insights</h1><p>Sector view across all sellers. Limited to CCO, DCO and Admin.</p></div>
    </div>
$secBody
    <div class="foot">Conceptual future-state mock-up with sample data. Not final product UI.</div>
  </div>
</main>
</div>
<script>
$js
</script>
</body>
</html>
"@
  Set-Content -LiteralPath (Join-Path $proj $sec.file) -Value $secPage -Encoding utf8
  "built $($sec.file)"
}
