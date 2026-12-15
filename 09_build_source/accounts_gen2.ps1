. (Join-Path $scratch 'plans.ps1')

function Get-AcctRoles($a) {
  if ($a.owner -eq '01') { return 'seller manager leader' }
  if (@('02', '03', '04') -contains $a.owner) { return 'manager leader' }
  return 'leader'
}

function Get-BandInfo($days) {
  if ($null -eq $days) { return @('No end date', 'p-grey') }
  if ($days -le 30) { return @('30 days or less', 'p-red') }
  if ($days -le 60) { return @('31 to 60 days', 'p-amber') }
  if ($days -le 90) { return @('61 to 90 days', 'p-green') }
  return @('Outside 90 days', 'p-grey')
}

function Get-HealthPill($h) {
  if ($h -eq 'Strong') { return 'p-green' }
  if ($h -eq 'At risk') { return 'p-red' }
  return 'p-blue'
}

function Get-StatusPill($s) {
  if ($s -eq 'On track') { return 'p-green' }
  if ($s -eq 'Close date at risk') { return 'p-red' }
  return 'p-amber'
}

function Get-ServicePill($s) {
  if ($s -eq 'Live') { return 'p-green' }
  if ($s -eq 'Renewal planned') { return 'p-blue' }
  return 'p-grey'
}

function Get-InitiativePill($s) {
  if ($s -eq 'Active') { return 'p-green' }
  if ($s -eq 'In planning') { return 'p-blue' }
  return 'p-grey'
}

function Get-RiskPill($s) {
  if ($s -eq 'High') { return 'p-orange' }
  if ($s -eq 'Medium') { return 'p-amber' }
  return 'p-green'
}

function Get-SignalPill($s) {
  if ($s -eq 'News' -or $s -eq 'Outlook') { return 'p-blue' }
  return 'p-grey'
}

function Format-Value($ccy, $v) { return $ccy + ' ' + ('{0:N0}' -f $v) }

$refDate = [datetime]'2026-11-12'
$gb = [Globalization.CultureInfo]'en-GB'

$acctSorted = $accounts | Sort-Object { $_.name }

$acctOptions = ''
foreach ($a in $acctSorted) {
  $acctOptions += '<option value="' + $a.id + '" data-roles="' + (Get-AcctRoles $a) + '">' + $a.name + ' (' + $a.sector + ')</option>'
}

$selectPanel = '<section class="panel" style="margin-bottom:12px"><div class="filters" style="align-items:center;margin-bottom:0"><select class="sel" style="flex:1;min-width:320px" data-account-select aria-label="Select account">' + $acctOptions + '</select><button class="btn sm" type="button" data-edit-plan>Edit plan</button><div class="meta">Accounts you own, or your team''s or sector''s accounts for your role. Select one to view its plan.</div></div></section>'

$accBlocks = ''
foreach ($a in $acctSorted) {
  $p = $plans[$a.id]
  $ownerName = 'Test Seller ' + $a.owner
  $mine = @($opps | Where-Object { $_.acct -eq $a.id })
  $total = 0; foreach ($o in $mine) { $total += $o.value }
  $band = Get-BandInfo $a.days
  $contractDate = $null
  if ($a.contractEnd -match '\d') { $contractDate = [datetime]::Parse($a.contractEnd, $gb) }
  $renewalText = if ($null -eq $a.days) { 'No contract end date in Sirion (test entry)' } else { 'Next renewal: ' + $a.contractEnd + ' (' + $a.days + ' days, ' + $band[0] + ')' }

  $serviceRows = ''
  foreach ($s in $p.services) { $f = $s.Split('|'); $serviceRows += '<div class="li"><div class="lead"><div class="rowicon">&#9776;</div><div><div class="t">' + $f[0] + '</div><div class="m">' + $f[1] + '</div></div></div><span class="pill ' + (Get-ServicePill $f[2]) + '">' + $f[2] + '</span></div>' }

  $oppRows = ''
  foreach ($o in $mine) { $oppRows += '<div class="li"><div class="lead"><div><div class="t">OPP-' + $o.id + ' · ' + $o.stage + '</div><div class="m">' + (Format-Value $o.ccy $o.value) + ' · close ' + $o.close + '</div></div></div><span class="pill ' + (Get-StatusPill $o.status) + '">' + $o.status + '</span></div>' }
  if ($mine.Count -eq 0) { $oppRows = '<div class="li"><div><div class="t">No open opportunities</div><div class="m">Nothing open in the pipeline for this account</div></div></div>' }

  $stakeRows = ''
  $pool = $contactPools[$a.sector]
  $letters = @('A', 'B', 'C', 'D', 'E')
  for ($i = 0; $i -lt 5; $i++) {
    $role = $pool[$i]
    $pill = if ($i -lt 2) { 'p-blue' } else { 'p-grey' }
    $stakeRows += '<div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">T' + $letters[$i] + '</div><div><div class="t">Test contact ' + $letters[$i] + '</div><div class="m">' + $role + '</div></div></div><span class="pill ' + $pill + '">Role ' + ($i + 1) + '</span></div>'
  }

  $contractRows = ''
  if ($null -eq $a.days) {
    $contractRows += '<div class="li"><div><div class="t">' + $p.contract + '</div><div class="m">No contract end date recorded</div></div><span class="pill p-grey">No end date</span></div>'
  } else {
    $contractRows += '<div class="li"><div><div class="t">' + $p.contract + '</div><div class="m">End ' + $a.contractEnd + '</div></div><span class="pill ' + $band[1] + '">' + $a.days + ' days</span></div>'
  }
  $base = if ($contractDate) { $contractDate } else { [datetime]'2027-06-30' }
  foreach ($extra in @(@('Support SOW (sample)', 6), @('Licence agreement (sample)', 12))) {
    $end = $base.AddMonths($extra[1])
    $d = [int]($end - $refDate).TotalDays
    $contractRows += '<div class="li"><div><div class="t">' + $extra[0] + '</div><div class="m">End ' + $end.ToString('d MMM yyyy', $gb) + ' (sample, beyond 90 days)</div></div><span class="pill p-grey">' + $d + ' days</span></div>'
  }

  $signalRows = ''
  foreach ($s in $p.signals) { $f = $s.Split('|'); $signalRows += '<div class="li"><div class="lead"><div><div class="t">' + $f[0] + '</div><div class="m">' + $f[1] + '</div></div></div><span class="pill ' + (Get-SignalPill $f[2]) + '">' + $f[2] + '</span></div>' }

  $initRows = ''
  foreach ($s in $p.initiatives) { $f = $s.Split('|'); $initRows += '<div class="li"><div><div class="t">' + $f[0] + '</div><div class="m">' + $f[1] + '</div></div><span class="pill ' + (Get-InitiativePill $f[2]) + '">' + $f[2] + '</span></div>' }

  $wsRows = ''
  foreach ($s in $p.whitespace) { $f = $s.Split('|'); $wsRows += '<div class="li"><div><div class="t">' + $f[0] + '</div><div class="m">' + $f[1] + '</div></div><div class="actions"><span class="pill p-blue" data-state>AI generated</span><button class="btn sm" type="button" data-status="Confirmed">Confirm</button><button class="btn sm out" type="button" data-status="Dismissed">Dismiss</button></div></div>' }

  $riskRows = ''
  foreach ($s in $p.risks) { $f = $s.Split('|'); $riskRows += '<div class="li"><div><div class="t">' + $f[0] + '</div><div class="m">Sample risk</div></div><span class="pill ' + (Get-RiskPill $f[1]) + '">' + $f[1] + '</span></div>' }

  $actRows = ''
  foreach ($s in $p.actions) { $f = $s.Split('|'); $actRows += '<div class="kv-row"><span>' + $f[0] + '</span><span class="strong">' + $f[1] + '</span></div>' }

  $accBlocks += '<div class="acct" data-acc="' + $a.id + '" data-roles="' + (Get-AcctRoles $a) + '" hidden>' + "`n" +
    '<div class="banner"><div><div class="v" style="font-size:18px">' + $a.name + '</div><div class="meta">' + $a.sector + ' · ' + $ownerName + '</div></div><div><div class="k">Relationship health</div><div class="v"><span class="pill ' + (Get-HealthPill $a.health) + '">' + $a.health + '</span></div></div><div><div class="k">Account owner</div><div class="v">' + $ownerName + '<small>Sales</small></div></div><div><div class="k">Plan status</div><div class="v"><span class="pill p-blue p-plain">' + $a.plan + '</span></div></div><div><div class="k">Next review due</div><div class="v">' + $a.review + '</div></div></div>' +
    '<div class="summary-line">' + $renewalText + ' · Open value ' + (Format-Value $a.ccy $total) + ' across ' + $mine.Count + ' opportunities · Reminders at ' + $a.reminder + '</div>' +
    '<div class="row c3">' +
    '<section class="panel"><div class="phead"><div class="badge">&#9776;</div><div><h2>Current services (' + $p.services.Count + ')</h2><div class="sub">Live delivery (sample)</div></div></div><div class="body">' + $serviceRows + '</div></section>' +
    '<section class="panel"><div class="phead"><div class="badge">&#9650;</div><div><h2>Active opportunities (' + $mine.Count + ')</h2><div class="sub">Open pipeline for this account</div></div><a class="more" href="pipeline.html">View all</a></div><div class="body">' + $oppRows + '</div></section>' +
    '<section class="panel"><div class="phead"><div class="badge">&#9819;</div><div><h2>Key stakeholders (5)</h2><div class="sub">Roles for the ' + $a.sector + ' template. No inferred ratings</div></div></div><div class="body">' + $stakeRows + '<div class="lock">LinkedIn summary: pending DPIA sign-off. Initials replace photographs.</div></div></section>' +
    '</div>' +
    '<details class="more-sec"><summary>Contracts, signals, initiatives, whitespace, risks and next actions</summary>' +
    '<div class="row c3" style="margin-top:12px">' +
    '<section class="panel"><div class="phead"><div class="badge">&#9632;</div><div><h2>Contracts and SOWs (3)</h2><div class="sub">Sirion end dates. Test entries</div></div></div><div class="body">' + $contractRows + '</div></section>' +
    '<section class="panel"><div class="phead"><div class="badge">&#9733;</div><div><h2>Customer and market signals (' + $p.signals.Count + ')</h2><div class="sub">Approved sources only</div></div></div><div class="body">' + $signalRows + '</div></section>' +
    '<section class="panel" data-editable><div class="phead"><div class="badge">&#9819;</div><div><h2>Strategic initiatives (' + $p.initiatives.Count + ')</h2><div class="sub">From the account plan</div></div></div><div class="body">' + $initRows + '</div></section>' +
    '</div>' +
    '<div class="row c2">' +
    '<section class="panel"><div class="phead"><div class="badge">&#10022;</div><div><h2>Whitespace themes (' + $p.whitespace.Count + ')</h2><div class="sub">AI-generated, for human review. Confirm or dismiss each one</div></div></div><div class="body">' + $wsRows + '</div></section>' +
    '<section class="panel" data-editable><div class="phead"><div class="badge">&#9888;</div><div><h2>Risks and considerations (' + $p.risks.Count + ')</h2><div class="sub">Sample risks</div></div></div><div class="body">' + $riskRows + '</div></section>' +
    '</div>' +
    '<div class="row c2">' +
    '<section class="panel" data-editable><div class="phead"><div class="badge">&#10003;</div><div><h2>Next actions (' + $p.actions.Count + ')</h2><div class="sub">Dated, owned by ' + $ownerName + '</div></div></div><div class="body">' + $actRows + '</div></section>' +
    '<section class="panel"><div class="phead"><div class="badge">&#9819;</div><div><h2>Sector notes</h2><div class="sub">' + $a.sector + ' template</div></div></div><div class="body"><div class="kv-row"><span>Sector</span><span>' + $a.sector + '</span></div><div class="kv-row"><span>Currency</span><span>' + $a.ccy + '</span></div><div class="kv-row"><span>Reminder lead times</span><span>' + $a.reminder + '</span></div></div></section>' +
    '</div>' +
    '</details>' +
    '</div>' + "`n"
}

$accBody = '    <div class="hero"><div><div class="hero-kicker">Sample accounts you can access</div><h2>Account Intelligence and Account Plan</h2><p>Select an account to view its plan, opportunities, contracts and signals.</p></div></div>

' + $selectPanel + "`n" + $accBlocks



