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

function Format-Value($ccy, $v) { return $ccy + ' ' + ('{0:N0}' -f $v) }

$acctSorted = $accounts | Sort-Object { $_.name }

$acctOptions = ''
foreach ($a in $acctSorted) {
  $acctOptions += '<option value="' + $a.id + '" data-roles="' + (Get-AcctRoles $a) + '">' + $a.name + ' (' + $a.sector + ')</option>'
}

$selectPanel = '<section class="panel" style="margin-bottom:12px"><div class="filters" style="align-items:center;margin-bottom:0"><select class="sel" style="flex:1;min-width:320px" data-account-select aria-label="Select account">' + $acctOptions + '</select><div class="meta">Accounts you own, or your team''s or sector''s accounts for your role. Select one to view its plan.</div></div></section>'

$accBlocks = '<div class="acct" data-acc="1001" data-roles="seller manager leader">' + $accAlpha + '</div>' + "`n"

foreach ($a in $acctSorted) {
  if ($a.id -eq '1001') { continue }
  $ownerName = 'Test Seller ' + $a.owner
  $mine = @($opps | Where-Object { $_.acct -eq $a.id })
  $total = 0; foreach ($o in $mine) { $total += $o.value }
  $band = Get-BandInfo $a.days
  $contractLine = if ($null -eq $a.days) { 'No contract end date in Sirion (test entry)' } else { $a.contractEnd + ' (' + $a.days + ' days, ' + $band[0] + ')' }
  $oppRows = ''
  foreach ($o in $mine) {
    $oppRows += '<div class="li"><div class="lead"><div><div class="t">OPP-' + $o.id + ' · ' + $o.stage + '</div><div class="m">' + (Format-Value $o.ccy $o.value) + ' · close ' + $o.close + '</div></div></div><span class="pill ' + (Get-StatusPill $o.status) + '">' + $o.status + '</span></div>'
  }
  if ($mine.Count -eq 0) { $oppRows = '<div class="li"><div><div class="t">No open opportunities</div><div class="m">Nothing in the pipeline for this account</div></div></div>' }
  $renewalDays = if ($null -eq $a.days) { 'No end date' } else { [string]$a.days + ' days' }
  $actions = '<div class="kv-row"><span>Confirm renewal approach</span><span class="strong">' + $(if ($null -eq $a.days) { 'Add end date' } elseif ($a.days -le 90) { 'Due in ' + $a.days + ' days' } else { 'After 90 days' }) + '</span></div>' + '<div class="kv-row"><span>Review open opportunities</span><span class="strong">' + $mine.Count + ' open</span></div>' + '<div class="kv-row"><span>Update account plan</span><span class="strong">' + $a.review + '</span></div>'
  $accBlocks += '<div class="acct" data-acc="' + $a.id + '" data-roles="' + (Get-AcctRoles $a) + '" hidden>' + "`n" +
    '<div class="banner"><div><div class="v" style="font-size:18px">' + $a.name + '</div><div class="meta">' + $a.sector + ' · ' + $ownerName + '</div></div><div><div class="k">Relationship health</div><div class="v"><span class="pill ' + (Get-HealthPill $a.health) + '">' + $a.health + '</span></div></div><div><div class="k">Account owner</div><div class="v">' + $ownerName + '<small>Sales</small></div></div><div><div class="k">Plan status</div><div class="v"><span class="pill p-blue p-plain">' + $a.plan + '</span></div></div><div><div class="k">Next review due</div><div class="v">' + $a.review + '</div></div></div>' +
    '<div class="summary-line">Open value ' + (Format-Value $a.ccy $total) + ' across ' + $mine.Count + ' opportunities · Contract ends ' + $contractLine + ' · Reminders at ' + $a.reminder + '</div>' +
    '<div class="row c2"><section class="panel"><div class="phead"><div class="badge">&#9650;</div><div><h2>Open opportunities (' + $mine.Count + ')</h2><div class="sub">Owned by ' + $ownerName + '</div></div></div><div class="body">' + $oppRows + '</div></section>' +
    '<section class="panel"><div class="phead"><div class="badge">&#8635;</div><div><h2>Contract and renewal</h2><div class="sub">Sirion end date (test entry)</div></div></div><div class="body"><div class="kv-row"><span>Contract end</span><span>' + $a.contractEnd + '</span></div><div class="kv-row"><span>Days to end</span><span>' + $renewalDays + '</span></div><div class="kv-row"><span>Renewal band</span><span class="pill ' + $band[1] + '">' + $band[0] + '</span></div><div class="kv-row"><span>Reminder lead times</span><span>' + $a.reminder + '</span></div></div></section></div>' +
    '<div class="row c2"><section class="panel"><div class="phead"><div class="badge">&#10003;</div><div><h2>Next actions (3)</h2><div class="sub">Generated from open opportunities and renewal</div></div></div><div class="body">' + $actions + '</div></section>' +
    '<section class="panel"><div class="phead"><div class="badge">&#9819;</div><div><h2>Sector notes</h2><div class="sub">' + $a.sector + ' template</div></div></div><div class="body"><div class="kv-row"><span>Sector</span><span>' + $a.sector + '</span></div><div class="kv-row"><span>Currency</span><span>' + $a.ccy + '</span></div><div class="kv-row"><span>Reminder lead times</span><span>' + $a.reminder + '</span></div><div class="lock">Sample data. Full account plan sections are shown for Sample Account Alpha.</div></div></section></div>' +
    '</div>' + "`n"
}

$accBody = $selectPanel + "`n" + $accBlocks

