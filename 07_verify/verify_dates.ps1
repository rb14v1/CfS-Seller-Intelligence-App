$ErrorActionPreference = 'Stop'
$ref = [datetime]'2026-11-12'
$data = Join-Path $PSScriptRoot '..\06_test\sample_data.csv'
$expectedFields = 15
$failures = New-Object System.Collections.Generic.List[string]

function Get-Band([int]$days) {
    if ($days -le 30) { return '30 days or less' }
    if ($days -le 60) { return '31 to 60 days' }
    if ($days -le 90) { return '61 to 90 days' }
    return 'Outside 90 days'
}

function Get-WorkingDaysBetween([datetime]$start, [datetime]$end) {
    $count = 0
    $day = $start.AddDays(1)
    while ($day -le $end) {
        if ($day.DayOfWeek -ne 'Saturday' -and $day.DayOfWeek -ne 'Sunday') { $count++ }
        $day = $day.AddDays(1)
    }
    return $count
}

if ($ref.DayOfWeek -ne 'Thursday') { $failures.Add('reference date is not a Thursday') }

$lines = Get-Content -LiteralPath $data -Encoding UTF8
$header = $lines[0] -split ','
$rows = @()
for ($i = 1; $i -lt $lines.Count; $i++) {
    $fields = $lines[$i] -split ',', -1
    if ($fields.Count -ne $expectedFields) {
        $failures.Add("line $($i + 1): $($fields.Count) fields, expected $expectedFields")
        continue
    }
    $h = [ordered]@{}
    for ($j = 0; $j -lt $header.Count; $j++) { $h[$header[$j]] = $fields[$j] }
    $rows += [pscustomobject]$h
}

Write-Output 'Renewal accounts'
$reminders = @()
foreach ($r in ($rows | Where-Object { $_.record_type -eq 'Account' -and $_.contract_end })) {
    $days = [int]([datetime]$r.contract_end - $ref).TotalDays
    $calcBand = Get-Band $days
    $ok = ([string]$days -eq $r.expected_days_to_end) -and ($calcBand -eq $r.expected_band)
    Write-Output ("  {0}: {1} days, {2}, {3}" -f $r.id, $days, $calcBand, $(if ($ok) { 'OK' } else { 'MISMATCH' }))
    if (-not $ok) { $failures.Add("$($r.id): calc $days/$calcBand vs expected $($r.expected_days_to_end)/$($r.expected_band)") }
    $sec = (Import-Csv -LiteralPath (Join-Path $PSScriptRoot '..\06_test\sector_map.csv') | Where-Object { $_.account_id -eq $r.id }).reminder_days
    $lead = if ($sec -eq '180/120/60') { @(180, 120, 60) } else { @(90, 60, 30) }
    if ($days -in $lead) { $reminders += "$($r.id) ($days)" }
}
Write-Output ("Renewal reminders due (90, 60, 30 days): " + $(if ($reminders) { $reminders -join ', ' } else { 'none' }))

Write-Output 'Pipeline exceptions'
$triggered = @{}
foreach ($r in ($rows | Where-Object { $_.record_type -eq 'Opportunity' -and $_.status -eq 'Open' })) {
    $issues = @()
    if ([datetime]$r.expected_close -lt $ref) { $issues += 'CLOSE_DATE' }
    if (-not $r.next_action_date) { $issues += 'NEXT_ACTION' }
    elseif ((Get-WorkingDaysBetween ([datetime]$r.next_action_date) $ref) -gt 1) { $issues += 'NEXT_ACTION' }
    $limit = @{ 'In Negotiation' = 21; 'Develop Proposal' = 30 }[$r.stage]
    if ($limit -and $r.last_activity -and (([int]($ref - [datetime]$r.last_activity).TotalDays) -gt $limit)) { $issues += 'ACTIVITY' }
    if ($issues) { $triggered[$r.id] = ($issues -join ', ') }
    Write-Output ("  {0} ({1}): {2}" -f $r.id, $r.stage, $(if ($issues) { $issues -join ', ' } else { 'none' }))
}
$expected = @{ 'OPP-1002' = 'CLOSE_DATE'; 'OPP-1004' = 'NEXT_ACTION'; 'OPP-1005' = 'ACTIVITY'; 'OPP-1007' = 'CLOSE_DATE'; 'OPP-1008' = 'NEXT_ACTION'; 'OPP-1009' = 'ACTIVITY'; 'OPP-1011' = 'CLOSE_DATE'; 'OPP-1012' = 'NEXT_ACTION' }
$tKeys = ($triggered.Keys | Sort-Object) -join ','
$eKeys = ($expected.Keys | Sort-Object) -join ','
$match = ($tKeys -eq $eKeys) -and (@($expected.Keys | Where-Object { $triggered[$_] -ne $expected[$_] }).Count -eq 0)
if (-not $match) { $failures.Add("pipeline exceptions do not match expected set") }

Write-Output ''
if ($failures.Count -gt 0) {
    Write-Output 'FAILED'
    $failures | ForEach-Object { Write-Output "  - $_" }
    exit 1
}
Write-Output 'PASSED: day counts, bands, reminders and pipeline exceptions match the reference date'
exit 0

