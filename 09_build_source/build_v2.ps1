$ErrorActionPreference = 'Stop'
$scratch = Split-Path -Parent $MyInvocation.MyCommand.Path
. (Join-Path $scratch 'data.ps1')
. (Join-Path $scratch 'charts.ps1')
$proj = "C:\Users\szkubyb\OneDrive - Version 1\Desktop\Commercial Operations\Copilot for Sales\CfS Seller Intelligence App\08_preview"
$css = (Get-Content -LiteralPath (Join-Path $proj 'styles.css') -Raw -Encoding utf8) + "`n" + (Get-Content -LiteralPath (Join-Path $scratch 'extra.css') -Raw -Encoding utf8)
$js = Get-Content -LiteralPath (Join-Path $scratch 'shared2.js') -Raw -Encoding utf8
$logo = (Get-Content -LiteralPath 'C:\Users\szkubyb\AppData\Local\Temp\claude\d71e2eb153dbd31b\8d11bfa9-dd82-4320-9acd-10f59f32102c\v1-logo-reverse.b64' -Raw).Trim()

$navItems = [ordered]@{
  home = @('seller_home.html', '&#8962;', 'Home')
  notifications = @('notifications.html', '&#9685;', 'Notifications')
  meetings = @('meetings.html', '&#9638;', 'Meetings')
  pipeline = @('pipeline.html', '&#9650;', 'Pipeline')
  renewals = @('renewals.html', '&#8635;', 'Renewals')
  accounts = @('accounts.html', '&#9776;', 'Accounts')
}

function Get-Shell([string]$active, [string]$userName, [string]$userRole, [string]$initials, [string]$searchText) {
  $menu = ''
  foreach ($k in $navItems.Keys) {
    $v = $navItems[$k]
    $cls = if ($k -eq $active) { ' class="on"' } else { '' }
    $menu += "    <a$cls href=""$($v[0])""><span class=""ic"">$($v[1])</span>$($v[2])</a>`n"
  }
  $teamCls = if ($active -eq 'team') { ' class="on"' } else { '' }
  return @"
<aside>
  <div class="brand"><img class="logo" alt="Version 1" src="data:image/png;base64,$logo"></div>
  <div class="brand-sub">Seller Intelligence</div>
  <nav class="menu">
$menu    <div class="sep"></div>
    <a$teamCls data-roles="manager leader" href="team.html"><span class="ic">&#9819;</span>Team activity</a>
    <a data-roles="leader" href="insights_private.html"><span class="ic">&#9632;</span>Private insights</a>
    <a data-roles="leader" href="insights_financial.html"><span class="ic">&#9632;</span>Financial Services insights</a>
    <a data-roles="leader" href="insights_ireland.html"><span class="ic">&#9632;</span>Ireland Public insights</a>
    <a data-roles="leader" href="insights_uk.html"><span class="ic">&#9632;</span>UK Public insights</a>
  </nav>
  <div class="side-foot">
    <nav class="menu">
      <a href="https://copilot.cloud.microsoft/agents/saleschat" target="_blank" rel="noopener"><span class="ic">&#10022;</span>Ask Copilot</a>
    </nav>
    <div class="slogan">Smarter together<br>for what's next.</div>
    <div class="bar"></div>
  </div>
</aside>
<main>
  <div class="topbar">
    <div class="title-tag">Seller Intelligence</div>
    <div class="search" role="link" tabindex="0" style="cursor:pointer" onclick="window.open('https://copilot.cloud.microsoft/agents/saleschat','_blank','noopener')">$searchText</div>
    <div class="date">Thu, 12 Nov 2026</div>
    <div class="bell">&#128276;</div>
    <div class="user" data-menu>
      <div class="avatar">$initials</div>
      <div><div class="n">$userName</div><div class="r">$userRole</div></div>
      <div class="pop" hidden>
        <div class="who"><strong>$userName</strong><br>$userRole · sample account</div>
        <div class="role-menu">
        <span class="item" data-set-role="seller" aria-pressed="true">View as: Seller</span>
        <span class="item" data-set-role="manager" aria-pressed="false">View as: Manager</span>
        <span class="item" data-set-role="leader" aria-pressed="false">View as: CCO, DCO or Admin</span>
        </div>
        <a href="settings.html">Settings</a>
        <span class="item">Sign out</span>
      </div>
    </div>
  </div>
"@
}

function Build-Page([string]$file, [string]$title, [string]$active, [string]$h1, [string]$sub, [string]$cta, [string]$body, [string]$userName = 'Test Seller 01', [string]$userRole = 'Seller', [string]$initials = 'TS', [string]$searchText = 'Ask Copilot a question about your accounts, opportunities or people...') {
  $shell = Get-Shell -active $active -userName $userName -userRole $userRole -initials $initials -searchText $searchText
  $ctaHtml = if ($cta) { "<div>$cta</div>" } else { '' }
  $html = @"
<!doctype html>
<html lang="en-GB">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$title</title>
<style>
$css
</style>
</head>
<body>
<div class="app">
$shell
  <div class="content">
$headHtml$body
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
  Set-Content -LiteralPath (Join-Path $proj $file) -Value $html -Encoding utf8
  "built $file"
}

# ---------- SELLER HOME ----------
$homeBody = @'
    <div class="hero">
      <div>
        <div class="hero-kicker">Thursday 12 November 2026</div>
        <h2>Good morning, Test Seller 01</h2>
        <p>You have 1 opportunity needing attention, 2 renewals due within 30 days and 5 actions to complete today.</p>
      </div>
      <div class="hero-cta"><a class="btn" href="pipeline.html">Open pipeline</a><a class="btn out" href="renewals.html">Renewals</a></div>
    </div>

    <div class="kpi-grid">
      <div class="kpi-card accent-teal">
        <div class="kpi-ico">&#9650;</div>
        <div class="kpi-body"><div class="kpi-val">10</div><div class="kpi-lbl">Open opportunities</div></div>
        <div class="kpi-side"><span class="trend up">&#9650; 2 this week</span><svg class="spark" viewBox="0 0 80 28"><polyline points="0,22 12,18 24,20 36,12 48,14 60,8 72,10 80,4" /></svg></div>
      </div>
      <div class="kpi-card accent-red">
        <div class="kpi-ico">&#9888;</div>
        <div class="kpi-body"><div class="kpi-val">1</div><div class="kpi-lbl">Needs attention</div></div>
        <div class="kpi-side"><span class="trend down">&#9660; 1 since Monday</span><svg class="spark" viewBox="0 0 80 28"><polyline points="0,8 12,10 24,6 36,12 48,16 60,14 72,18 80,20" /></svg></div>
      </div>
      <div class="kpi-card accent-amber">
        <div class="kpi-ico">&#8635;</div>
        <div class="kpi-body"><div class="kpi-val">5</div><div class="kpi-lbl">Renewals in 90 days</div></div>
        <div class="kpi-side"><span class="trend flat">&#8594; no change</span><svg class="spark" viewBox="0 0 80 28"><polyline points="0,14 12,14 24,12 36,14 48,13 60,14 72,13 80,14" /></svg></div>
      </div>
      <div class="kpi-card accent-green">
        <div class="kpi-ico">&#10003;</div>
        <div class="kpi-body"><div class="kpi-val">5</div><div class="kpi-lbl">Actions due</div></div>
        <div class="kpi-side"><span class="trend up">&#9650; 3 done this week</span><svg class="spark" viewBox="0 0 80 28"><polyline points="0,20 12,18 24,16 36,14 48,12 60,10 72,8 80,6" /></svg></div>
      </div>
    </div>

    <div class="row c2">
      <section class="panel chart-card">
        <div class="phead"><div class="badge">&#9632;</div><div><h2>Pipeline by stage</h2><div class="sub">Select a segment to filter your opportunities</div></div><span class="spacer"></span><button class="btn sm out" type="button" data-pick-clear>Clear</button></div>
        <div class="donut-wrap"><svg viewBox="0 0 42 42" class="donut-svg" role="img" aria-label="Donut chart"><g transform="rotate(-90 21 21)"><circle cx="21" cy="21" r="15.9" fill="none" style="stroke:var(--line)" stroke-width="5"/><circle class="seg" data-pick="stage" data-value="Qualify" cx="21" cy="21" r="15.9" fill="none" style="stroke:var(--teal)" stroke-width="5" pathLength="100" stroke-dasharray="40 60" stroke-dashoffset="0"/><circle class="seg" data-pick="stage" data-value="Discover" cx="21" cy="21" r="15.9" fill="none" style="stroke:var(--blue)" stroke-width="5" pathLength="100" stroke-dasharray="20 80" stroke-dashoffset="-40"/><circle class="seg" data-pick="stage" data-value="Develop Proposal" cx="21" cy="21" r="15.9" fill="none" style="stroke:var(--amber)" stroke-width="5" pathLength="100" stroke-dasharray="20 80" stroke-dashoffset="-60"/><circle class="seg" data-pick="stage" data-value="In Negotiation" cx="21" cy="21" r="15.9" fill="none" style="stroke:var(--green)" stroke-width="5" pathLength="100" stroke-dasharray="20 80" stroke-dashoffset="-80"/></g><text x="21" y="22.5" text-anchor="middle" class="donut-total">10</text></svg><div class="legend-list"><div class="legend-item" data-pick="stage" data-value="Qualify"><span class="dot" style="background:var(--teal)"></span><span class="lbl">Qualify</span><b>4</b></div><div class="legend-item" data-pick="stage" data-value="Discover"><span class="dot" style="background:var(--blue)"></span><span class="lbl">Discover</span><b>2</b></div><div class="legend-item" data-pick="stage" data-value="Develop Proposal"><span class="dot" style="background:var(--amber)"></span><span class="lbl">Develop Proposal</span><b>2</b></div><div class="legend-item" data-pick="stage" data-value="In Negotiation"><span class="dot" style="background:var(--green)"></span><span class="lbl">In Negotiation</span><b>2</b></div></div></div>
      </section>
      <section class="panel chart-card">
        <div class="phead"><div class="badge">&#9632;</div><div><h2>Renewals by band</h2><div class="sub">Select a bar to filter your renewals</div></div></div>
        <div class="bar-chart">
          <div class="bar-col" data-pick="band" data-value="red"><div class="bar-track"><div class="bar-fill" style="height:100%;background:var(--red)"></div></div><b>2</b><span>30 days or less</span></div>
          <div class="bar-col" data-pick="band" data-value="amber"><div class="bar-track"><div class="bar-fill" style="height:100%;background:var(--amber)"></div></div><b>2</b><span>31 to 60 days</span></div>
          <div class="bar-col" data-pick="band" data-value="green"><div class="bar-track"><div class="bar-fill" style="height:50%;background:var(--green)"></div></div><b>1</b><span>61 to 90 days</span></div>
        </div>
      </section>
    </div>

    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#10148;</div><div><h2>Do next (5)</h2><div class="sub">Ranked by urgency across meetings, renewals and actions</div></div></div>
        <div class="body">
          <div class="li"><div class="lead"><span class="chk"></span><div><div class="t">Review close date: Sample Opportunity Bravo 1</div><div class="m">Expected close 5 Nov has passed · EUR 120,000</div></div></div><button class="btn sm" type="button" data-done>Mark done</button></div>
          <div class="li"><div class="lead"><span class="chk"></span><div><div class="t">Prepare: Sample Account Alpha discovery call</div><div class="m">Starts 10:00 · in 40 min · Test contacts A and B</div></div></div><button class="btn sm" type="button" data-select-meeting="alpha">Prepare</button></div>
          <div class="li"><div class="lead"><span class="chk"></span><div><div class="t">Engage customer: Sample Account Lima renewal</div><div class="m">Contract ends in 20 days · Reminder not yet due</div></div></div><button class="btn sm out" type="button" data-done>Mark done</button></div>
          <div class="li"><div class="lead"><span class="chk"></span><div><div class="t">Match unmatched prospect call to an account</div><div class="m">14:00 today · domain not in CRM</div></div></div><button class="btn sm out" type="button" data-match>Match to account</button></div>
          <div class="li"><div class="lead"><span class="chk"></span><div><div class="t">Update next action: Sample Opportunity Lima 1</div><div class="m">Next action due 14 Nov · Qualify · GBP 39,000</div></div></div><button class="btn sm out" type="button" data-done>Mark done</button></div>
        </div>
      </section>
    </div>

    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9638;</div><div><h2>Upcoming meetings (5)</h2><div class="sub">Customer meetings, external attendees only</div></div><a class="more" href="meetings.html">View all &rsaquo;</a></div>
        <div class="body">
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov 10:00</div><div><div class="t">Sample Account Alpha: discovery call</div><div class="m">Test contacts A and B · Outlook</div></div></div><span class="pill p-green" data-state>Brief ready</span></div>
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov 12:00</div><div><div class="t">Sample Account Lima: renewal call</div><div class="m">Renewal of 20 days · Teams</div></div></div><span class="pill p-amber" data-state>Not prepared</span></div>
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov 14:00</div><div><div class="t">Unmatched prospect call</div><div class="m">Domain not in CRM. Brief not generated</div></div></div><span class="pill p-red" data-state>No CRM match</span></div>
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov 15:00</div><div><div class="t">Sample Account Mike: product review</div><div class="m">Develop Proposal opportunity linked</div></div></div><span class="pill p-amber" data-state>Not prepared</span></div>
          <div class="li"><div class="lead"><div class="time">Mon 16 Nov 10:00</div><div><div class="t">Sample Account November: kickoff</div><div class="m">In Negotiation opportunity linked</div></div></div><span class="pill p-grey" data-state>Not yet due</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Your opportunities (10)</h2><div class="sub">Tap an item to see its details</div></div><a class="more" href="pipeline.html">View all &rsaquo;</a></div>
        <div class="body">
          <details class="xrow" data-stage="Qualify"><summary><span class="t">Sample Opportunity Bravo 1</span><span class="pill p-red">Close date at risk</span></summary><div class="xbody">Sample Account Bravo · Qualify · EUR 120,000 · close 5 Nov 2026 (passed)</div></details>
          <details class="xrow" data-stage="Qualify"><summary><span class="t">Sample Opportunity Alpha 1</span><span class="pill p-green">On track</span></summary><div class="xbody">Sample Account Alpha · Qualify · EUR 85,000 · close 15 Dec 2026</div></details>
          <details class="xrow" data-stage="Qualify"><summary><span class="t">Sample Opportunity Lima 1</span><span class="pill p-green">On track</span></summary><div class="xbody">Sample Account Lima · Qualify · GBP 39,000 · close 10 Dec 2026</div></details>
          <details class="xrow" data-stage="Discover"><summary><span class="t">Sample Opportunity Alpha 3</span><span class="pill p-green">On track</span></summary><div class="xbody">Sample Account Alpha · Discover · EUR 38,000 · close 12 Feb 2027</div></details>
          <details class="xrow" data-stage="Discover"><summary><span class="t">Sample Opportunity Lima 2</span><span class="pill p-green">On track</span></summary><div class="xbody">Sample Account Lima · Discover · GBP 26,000 · close 29 Jan 2027</div></details>
          <details class="xrow" data-stage="Develop Proposal"><summary><span class="t">Sample Opportunity Alpha 2</span><span class="pill p-green">On track</span></summary><div class="xbody">Sample Account Alpha · Develop Proposal · EUR 64,000 · close 22 Dec 2026</div></details>
          <details class="xrow" data-stage="Develop Proposal"><summary><span class="t">Sample Opportunity Mike 1</span><span class="pill p-green">On track</span></summary><div class="xbody">Sample Account Mike · Develop Proposal · EUR 110,000 · close 18 Dec 2026</div></details>
          <details class="xrow" data-stage="In Negotiation"><summary><span class="t">Sample Opportunity November 1</span><span class="pill p-green">On track</span></summary><div class="xbody">Sample Account November · In Negotiation · EUR 220,000 · close 15 Dec 2026</div></details>
          <details class="xrow" data-stage="In Negotiation"><summary><span class="t">Sample Opportunity Alpha 5</span><span class="pill p-green">On track</span></summary><div class="xbody">Sample Account Alpha · In Negotiation · EUR 140,000 · close 4 Dec 2026</div></details>
          <details class="xrow" data-stage="Qualify"><summary><span class="t">Sample Opportunity Alpha 4</span><span class="pill p-green">On track</span></summary><div class="xbody">Sample Account Alpha · Qualify · EUR 27,000 · close 5 Mar 2027</div></details>
        </div>
      </section>
    </div>

    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#8635;</div><div><h2>Renewals, next 90 days (5)</h2><div class="sub">Bands from contract end date. Test entries</div></div><a class="more" href="renewals.html">View all &rsaquo;</a></div>
        <div class="body">
          <div class="li" data-band="red"><div class="lead"><div><div class="t">Sample Account Alpha</div><div class="m">End 27 Nov 2026 · 15 days</div></div></div><span class="pill p-red">30 days or less</span></div>
          <div class="li" data-band="red"><div class="lead"><div><div class="t">Sample Account Lima</div><div class="m">End 2 Dec 2026 · 20 days</div></div></div><span class="pill p-red">30 days or less</span></div>
          <div class="li" data-band="amber"><div class="lead"><div><div class="t">Sample Account Bravo</div><div class="m">End 27 Dec 2026 · 45 days</div></div></div><span class="pill p-amber">31 to 60 days</span></div>
          <div class="li" data-band="amber"><div class="lead"><div><div class="t">Sample Account Mike</div><div class="m">End 6 Jan 2027 · 55 days</div></div></div><span class="pill p-amber">31 to 60 days</span></div>
          <div class="li" data-band="green"><div class="lead"><div><div class="t">Sample Account November</div><div class="m">End 21 Jan 2027 · 70 days</div></div></div><span class="pill p-green">61 to 90 days</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10003;</div><div><h2>Actions due (5)</h2><div class="sub">Generated from your open alerts and renewals</div></div></div>
        <div class="body">
          <div class="li"><div class="lead"><span class="chk"></span><div class="t">Review close date: Sample Opportunity Bravo 1</div></div><span class="due">Today</span></div>
          <div class="li"><div class="lead"><span class="chk"></span><div class="t">Prepare renewal call: Sample Account Lima</div></div><span class="due">Tomorrow</span></div>
          <div class="li"><div class="lead"><span class="chk"></span><div class="t">Update next action: Sample Opportunity Lima 1</div></div><span class="due">14 Nov</span></div>
          <div class="li"><div class="lead"><span class="chk"></span><div class="t">Log activity: Sample Opportunity Alpha 5</div></div><span class="due">16 Nov</span></div>
          <div class="li"><div class="lead"><span class="chk"></span><div class="t">Prepare renewal proposal: Sample Account Mike</div></div><span class="due">17 Nov</span></div>
        </div>
      </section>
    </div>

    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#9632;</div><div><h2>Account news (5)</h2><div class="sub">Sample headlines from approved sample sources, linked to your accounts</div></div><a class="more" href="accounts.html">View all &rsaquo;</a></div>
        <div class="news-grid">
          <div class="news-card"><div class="news-tag">Private Sector</div><div class="t">Data platform investment</div><div class="m">Sample Account Alpha · Sample News Source A · 9 Nov 2026</div><span class="src news">OFF-DATA-01 (suggested)</span></div>
          <div class="news-card"><div class="news-tag">UK Public Sector</div><div class="t">Fleet modernisation</div><div class="m">Sample Account Lima · Sample News Source B · 8 Nov 2026</div><span class="src news">OFF-CLOUD-02 (suggested)</span></div>
          <div class="news-card"><div class="news-tag">Financial Services</div><div class="t">Analytics hiring</div><div class="m">Sample Account Mike · Sample News Source A · 10 Nov 2026</div><span class="src news">OFF-DATA-01 (suggested)</span></div>
          <div class="news-card"><div class="news-tag">Ireland Public Sector</div><div class="t">Regional expansion</div><div class="m">Sample Account November · Sample News Source B · 6 Nov 2026</div><span class="src news">OFF-PROC-03 (suggested)</span></div>
          <div class="news-card"><div class="news-tag">Financial Services</div><div class="t">Contract review</div><div class="m">Sample Account Bravo · Sample News Source A · 4 Nov 2026</div><span class="src news">OFF-PROC-03 (suggested)</span></div>
        </div>
      </section>
    </div>
'@
Build-Page -file 'seller_home.html' -title 'Seller Home (wireframe)' -active 'home' -h1 'Seller Home' -sub 'Your customer and commercial priorities for today. Your own records only.' -cta '' -body $homeBody

# ---------- NOTIFICATIONS ----------
$notifBody = @'
    <div class="hero">
      <div>
        <div class="hero-kicker">Thursday 12 November 2026</div>
        <h2>Notifications</h2>
        <p>7 alerts need your attention today. One is critical and cannot be snoozed.</p>
      </div>
      <div class="hero-cta"><a class="btn" href="settings.html">Reminder settings</a></div>
    </div>

    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#9685;</div><div><h2>Today's notifications (7)</h2><div class="sub">Filter by type, select several, or act on each alert</div></div></div>
        <div class="chips">
          <button class="chip" type="button" data-chip="all" aria-pressed="true">All</button>
          <button class="chip" type="button" data-chip="control" aria-pressed="false">Control</button>
          <button class="chip" type="button" data-chip="close" aria-pressed="false">Close date</button>
          <button class="chip" type="button" data-chip="nextaction" aria-pressed="false">Next action</button>
          <button class="chip" type="button" data-chip="renewal" aria-pressed="false">Renewal</button>
          <button class="chip" type="button" data-chip="activity" aria-pressed="false">Activity</button>
          <button class="chip" type="button" data-chip="plan" aria-pressed="false">Plan</button>
        </div>
        <div class="bulk">
          <span>Select alerts, then:</span>
          <button class="btn sm out" type="button" data-bulk="snooze">Snooze selected</button>
          <button class="btn sm out" type="button" data-bulk="done">Mark selected done</button>
        </div>
        <div class="body">
          <div class="li alert-row" data-type="control"><div class="lead"><input class="sel" type="checkbox" aria-label="Select"><div class="rowicon">&#9638;</div><div><div class="t">Control: DPIA not signed</div><div class="m">LinkedIn summary pending · Named control owner · 2 hours ago</div></div></div><div class="actions"><span class="pill p-red">Critical</span><button class="btn sm out" type="button" data-done>Done</button></div></div>
          <div class="li alert-row" data-type="close"><div class="lead"><input class="sel" type="checkbox" aria-label="Select"><div class="rowicon">&#9650;</div><div><div class="t">Close date at risk</div><div class="m">Sample Opportunity Bravo 1 · Expected close 5 Nov 2026</div></div></div><div class="actions"><span class="src d365">Dynamics 365</span><span class="pill p-red">High</span><button class="btn sm out" type="button" data-snooze>Snooze</button><button class="btn sm" type="button" data-done>Done</button></div></div>
          <div class="li alert-row" data-type="renewal"><div class="lead"><input class="sel" type="checkbox" aria-label="Select"><div class="rowicon">&#8635;</div><div><div class="t">Renewal window, 20 days</div><div class="m">Sample Account Lima · End 2 Dec 2026 · Reminder not yet due</div></div></div><div class="actions"><span class="src d365">Dynamics 365</span><span class="pill p-red">High</span><button class="btn sm out" type="button" data-snooze>Snooze</button><button class="btn sm" type="button" data-done>Done</button></div></div>
          <div class="li alert-row" data-type="renewal"><div class="lead"><input class="sel" type="checkbox" aria-label="Select"><div class="rowicon">&#8635;</div><div><div class="t">Renewal window, 55 days</div><div class="m">Sample Account Mike · End 6 Jan 2027</div></div></div><div class="actions"><span class="src d365">Dynamics 365</span><span class="pill p-amber">Medium</span><button class="btn sm out" type="button" data-snooze>Snooze</button><button class="btn sm" type="button" data-done>Done</button></div></div>
          <div class="li alert-row" data-type="activity"><div class="lead"><input class="sel" type="checkbox" aria-label="Select"><div class="rowicon">&#9650;</div><div><div class="t">No recent activity</div><div class="m">Sample Opportunity Alpha 3 · 26 days since last activity</div></div></div><div class="actions"><span class="src d365">Dynamics 365</span><span class="pill p-amber">Medium</span><button class="btn sm out" type="button" data-snooze>Snooze</button><button class="btn sm" type="button" data-done>Done</button></div></div>
          <div class="li alert-row" data-type="nextaction"><div class="lead"><input class="sel" type="checkbox" aria-label="Select"><div class="rowicon">&#9650;</div><div><div class="t">Missing next action</div><div class="m">Sample Opportunity Lima 2 · Next action due 18 Nov 2026</div></div></div><div class="actions"><span class="src d365">Dynamics 365</span><span class="pill p-green">Low</span><button class="btn sm out" type="button" data-snooze>Snooze</button><button class="btn sm" type="button" data-done>Done</button></div></div>
          <div class="li alert-row" data-type="plan"><div class="lead"><input class="sel" type="checkbox" aria-label="Select"><div class="rowicon">&#9819;</div><div><div class="t">Account plan action due</div><div class="m">Sample Account Alpha · Due in 5 days</div></div></div><div class="actions"><span class="src d365">Dynamics 365</span><span class="pill p-green">Low</span><button class="btn sm out" type="button" data-snooze>Snooze</button><button class="btn sm" type="button" data-done>Done</button></div></div>
        </div>
      </section>
    </div>

    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Daily summary preview (5)</h2><div class="sub">What you receive each morning (sample)</div></div></div>
        <div class="body">
          <div class="kv-row"><span><span class="pill p-red">1</span> meeting to prepare</span><span class="meta">Sample Account Alpha</span></div>
          <div class="kv-row"><span><span class="pill p-amber">2</span> opportunities need attention</span><span class="meta">Bravo, Lima 2</span></div>
          <div class="kv-row"><span><span class="pill p-amber">2</span> contracts in renewal window</span><span class="meta">Lima 20 days, Mike 55 days</span></div>
          <div class="kv-row"><span><span class="pill p-grey">2</span> relevant account news items</span><span class="meta">Lima, Mike</span></div>
          <div class="kv-row"><span><span class="pill p-red">1</span> critical control alert</span><span class="meta">DPIA not signed</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9888;</div><div><h2>Critical alerts (1)</h2><div class="sub">Never suppressed by the daily cap, quiet hours or snooze</div></div></div>
        <div class="body">
          <div class="li"><div><div class="t">Control: DPIA not signed</div><div class="m">Blocks LinkedIn data in briefs. Named control owner</div></div><span class="pill p-red">Critical</span></div>
          <div class="grow"></div>
          <div class="lock">Snooze and the daily cap do not apply to critical alerts.</div>
        </div>
      </section>
    </div>
'@
Build-Page -file 'notifications.html' -title 'Notifications (wireframe)' -active 'notifications' -h1 'Notifications' -sub "Manage today's actions and reminders." -cta '' -body $notifBody

# ---------- MEETINGS ----------
$meetBody = @'
    <div class="hero">
      <div>
        <div class="hero-kicker">Next working day: Friday 13 November 2026</div>
        <h2>Meetings</h2>
        <p>3 customer meetings this week. Prepare each brief before the meeting starts.</p>
      </div>
      <div class="hero-cta"><a class="btn" href="#">Refresh preparation</a></div>
    </div>

    <section class="panel" style="margin-bottom:12px">
      <div class="filters" style="align-items:center;margin-bottom:0">
        <div class="seg"><span class="on" data-view="today" aria-pressed="true">Today</span><span data-view="week" aria-pressed="false">This week</span></div>
        <select class="sel" style="flex:1;min-width:300px" data-meeting-select aria-label="Select meeting">
          <option value="alpha">Fri 13 Nov, 10:00 · Sample Account Alpha · Discovery call</option>
          <option value="lima">Fri 13 Nov, 12:00 · Sample Account Lima · Renewal call</option>
          <option value="unmatched">Fri 13 Nov, 14:00 · Unmatched prospect call</option>
          <option value="mike">Fri 13 Nov, 15:00 · Sample Account Mike · Product review</option>
          <option value="november">Mon 16 Nov, 10:00 · Sample Account November · Kickoff</option>
        </select>
        <span class="pill p-green" data-meeting-status>Brief ready</span>
        <div class="meta">Preparation is generated only for the selected meeting.</div>
      </div>
    </section>
    <div data-view-block="today">

    <div class="brief" data-brief="alpha" data-prepared="1" data-label="Brief ready" data-pill="p-green">
      <div class="brief-content">
        <div class="row c2">
          <section class="panel">
            <div class="phead"><div class="badge">&#9787;</div><div><h2>Contact brief</h2><div class="sub">Sample Account Alpha · Private Sector · Brief generated 12 Nov 2026, 07:00</div></div></div>
            <div class="body">
              <div style="display:flex;gap:12px;align-items:center;margin-bottom:10px"><div class="avatar" style="width:44px;height:44px;font-size:15px">TA</div><div><div class="strong">Test contact A</div><div class="meta">Sponsor (sample) · Sample Account Alpha</div></div></div>
              <div class="kv">
                <div>Role and remit</div><div>Manages the data platform budget (sample)</div>
                <div>Relationship</div><div><span class="pill p-green">Strong</span> Long-term relationship (sample)</div>
                <div>Known priorities</div><div>Data platform review; reporting</div>
                <div>Recent interactions</div><div>Discovery call agenda, 10 Nov 2026</div>
                <div>Next step</div><div>Confirm scope before the renewal date</div>
              </div>
              <div class="grow"></div>
              <div class="lock">LinkedIn Sales Navigator: pending DPIA sign-off. Initials replace photographs. No inferred ratings.</div>
            </div>
          </section>
          <section class="panel">
            <div class="phead"><div class="badge">&#9650;</div><div><h2>Customer and opportunity position</h2><div class="sub">Dynamics 365</div></div></div>
            <div class="body">
              <div class="kv">
                <div>Account status</div><div>Active</div>
                <div>Active opportunities</div><div>5 of 10 owned by you (EUR 85,000 for this one)</div>
                <div>Primary opportunity</div><div>Sample Opportunity Alpha 1 · Qualify · Close 15 Dec 2026</div>
                <div>Last activity</div><div>10 Nov 2026</div>
                <div>Contract</div><div>Ends 27 Nov 2026 · 15 days · <span class="pill p-red">30 days or less</span></div>
                <div>Account plan</div><div>Draft. Next review 15 Dec 2026</div>
              </div>
            </div>
          </section>
        </div>
        <div class="row c2">
          <section class="panel">
            <div class="phead"><div class="badge">&#9733;</div><div><h2>Account signals (5)</h2><div class="sub">Sample news and signals with source and date</div></div></div>
            <div class="body">
              <div class="li"><div class="lead"><div><div class="t">Sample news: data platform investment</div><div class="m">Sample News Source A · 9 Nov 2026</div></div></div><span class="src news">External</span></div>
              <div class="li"><div class="lead"><div><div class="t">Reporting and automation review</div><div class="m">Signal from contract notes · 11 Nov 2026</div></div></div><span class="src d365">Dynamics 365</span></div>
              <div class="li"><div class="lead"><div><div class="t">Budget cycle opens in Q1 2027</div><div class="m">Signal from account plan · 10 Nov 2026</div></div></div><span class="src d365">Account plan</span></div>
              <div class="li"><div class="lead"><div><div class="t">New data lead appointed</div><div class="m">Sample news, LinkedIn pending DPIA · 8 Nov 2026</div></div></div><span class="pill p-grey">Pending</span></div>
              <div class="li"><div class="lead"><div><div class="t">Renewal conversation started</div><div class="m">Signal from Outlook thread · 3 Nov 2026</div></div></div><span class="src outlook">Outlook</span></div>
            </div>
          </section>
          <section class="panel">
            <div class="phead"><div class="badge">&#9993;</div><div><h2>Recent Outlook and Teams interactions (5)</h2><div class="sub">Your own items only</div></div></div>
            <div class="body">
              <div class="li"><div class="lead"><span class="src outlook">Outlook</span><div><div class="t">RE: Discovery call agenda</div><div class="m">Thanks for the update. Let's confirm the data platform scope · 10 Nov</div></div></div></div>
              <div class="li"><div class="lead"><span class="src teams">Teams</span><div><div class="t">Data platform scope</div><div class="m">Chat with Test contact A · 9 Nov</div></div></div></div>
              <div class="li"><div class="lead"><span class="src outlook">Outlook</span><div><div class="t">Introduction to data platform</div><div class="m">Shared initial information and case studies · 3 Nov</div></div></div></div>
              <div class="li"><div class="lead"><span class="src teams">Teams</span><div><div class="t">Lima renewal timing</div><div class="m">Chat with Lima procurement · 6 Nov</div></div></div></div>
              <div class="li"><div class="lead"><span class="src outlook">Outlook</span><div><div class="t">Mike product review invite</div><div class="m">Calendar invite sent · 5 Nov</div></div></div></div>
            </div>
          </section>
        </div>
        <div class="row c1">
          <section class="panel">
            <div class="phead"><div class="badge">&#10022;</div><div><h2>From insight to action (5)</h2><div class="sub">Five parts of the brief. AI-generated steps are for seller review</div></div></div>
            <div class="body">
              <div class="flow"><div class="ico">&#9679;</div><div class="strong">Signal</div><div class="meta">Sample news: data platform investment (9 Nov 2026, Sample News Source A)</div></div>
              <div class="flow"><div class="ico">&#8595;</div><div class="strong">Customer implication</div><div class="meta">Likely investment in data platform and reporting (hypothesis)</div></div>
              <div class="flow"><div class="ico">&#9650;</div><div class="strong">Relevant Version 1 capability</div><div class="meta">Data and AI advisory, OFF-DATA-01 (sample reference)</div></div>
              <div class="flow"><div class="ico">&#9632;</div><div class="strong">Supporting source</div><div class="meta">Sample News Source A, 9 Nov 2026</div></div>
              <div class="flow"><div class="ico">&#10003;</div><div class="strong">Seller action</div><div class="meta">Confirm the data platform scope with Test contact A before the renewal date</div></div>
            </div>
          </section>
        </div>
      </div>
      <div class="row c1 brief-empty" hidden>
        <section class="panel">
          <div class="phead"><div class="badge">&#9787;</div><div><h2>Brief not prepared</h2><div class="sub">Sample Account Alpha discovery call</div></div></div>
          <div class="body"><button class="btn" type="button" data-prepare="alpha">Prepare brief</button></div>
        </section>
      </div>
    </div>

    <div class="brief" data-brief="lima" data-prepared="0" data-label="Not prepared" data-pill="p-amber">
      <div class="row c1 brief-empty">
        <section class="panel">
          <div class="phead"><div class="badge">&#9787;</div><div><h2>Brief not prepared</h2><div class="sub">Sample Account Lima renewal call, Fri 13 Nov 12:00. Sources: CRM, Outlook calendar, approved news</div></div></div>
          <div class="body">
            <div class="kv-row"><span>Renewal window</span><span>20 days (30 days or less)</span></div>
            <div style="margin-top:12px"><button class="btn" type="button" data-prepare="lima">Prepare brief</button></div>
          </div>
        </section>
      </div>
      <div class="row c1 brief-content" hidden>
        <section class="panel">
          <div class="phead"><div class="badge">&#9787;</div><div><h2>Meeting brief: Sample Account Lima renewal call</h2><div class="sub">Brief generated 12 Nov 2026 from approved sources. Five parts</div></div></div>
          <div class="body">
            <div class="kv-row"><span>1. Contact</span><span>Test contact F, procurement lead (sample). Relationship: Stable</span></div>
            <div class="kv-row"><span>2. Account status</span><span>Fleet services SOW ends 2 Dec 2026 (20 days). Open: Lima 1 (Qualify, GBP 39,000, close 10 Dec), Lima 2 (Discover, GBP 26,000, close 29 Jan 2027)</span></div>
            <div class="kv-row"><span>3. Market news</span><span>UK public-sector procurement news (sample, Sample News Source B), 8 Nov 2026</span></div>
            <div class="kv-row"><span>4. Version 1 fit (AI-generated)</span><span>Cloud services, OFF-CLOUD-02 (sample reference, UK public catalogue), for seller review</span></div>
            <div class="kv-row"><span>5. Seller action</span><span>Agree renewal scope and pricing before 2 Dec 2026</span></div>
            <div class="lock">LinkedIn summary: pending DPIA sign-off.</div>
          </div>
        </section>
      </div>
    </div>

    <div class="brief" data-brief="unmatched" data-prepared="0" data-label="No CRM match" data-pill="p-red">
      <div class="row c1 brief-empty">
        <section class="panel">
          <div class="phead"><div class="badge">&#9888;</div><div><h2>No CRM match. Brief not generated</h2><div class="sub">Fri 13 Nov, 14:00. Attendee domain is not in CRM</div></div></div>
          <div class="body">
            <div class="kv-row"><span>Next step</span><span>Match the attendee to an account to generate a brief</span></div>
            <div style="margin-top:12px"><button class="btn out sm" type="button" data-match-brief>Match to account</button></div>
          </div>
        </section>
      </div>
    </div>

    <div class="brief" data-brief="mike" data-prepared="0" data-label="Not prepared" data-pill="p-amber">
      <div class="row c1 brief-empty">
        <section class="panel">
          <div class="phead"><div class="badge">&#9787;</div><div><h2>Brief not prepared</h2><div class="sub">Sample Account Mike product review, Fri 13 Nov 15:00. Sources: CRM, Outlook calendar, approved news</div></div></div>
          <div class="body">
            <div class="kv-row"><span>Licence renewal</span><span>55 days (31 to 60 days)</span></div>
            <div style="margin-top:12px"><button class="btn" type="button" data-prepare="mike">Prepare brief</button></div>
          </div>
        </section>
      </div>
      <div class="row c1 brief-content" hidden>
        <section class="panel">
          <div class="phead"><div class="badge">&#9787;</div><div><h2>Meeting brief: Sample Account Mike product review</h2><div class="sub">Brief generated 12 Nov 2026 from approved sources. Five parts</div></div></div>
          <div class="body">
            <div class="kv-row"><span>1. Contact</span><span>Test contact G, product owner (sample). Relationship: Stable</span></div>
            <div class="kv-row"><span>2. Account status</span><span>Product review licence ends 6 Jan 2027 (55 days). Open: Mike 1 (Develop Proposal, EUR 110,000, close 18 Dec 2026)</span></div>
            <div class="kv-row"><span>3. Market news</span><span>Financial services market news (sample, Sample News Source A), 10 Nov 2026</span></div>
            <div class="kv-row"><span>4. Version 1 fit (AI-generated)</span><span>Data and AI advisory, OFF-DATA-01 (sample reference, financial services catalogue), for seller review</span></div>
            <div class="kv-row"><span>5. Seller action</span><span>Prepare renewal options before the product review</span></div>
            <div class="lock">LinkedIn summary: pending DPIA sign-off.</div>
          </div>
        </section>
      </div>
    </div>

    <div class="brief" data-brief="november" data-prepared="0" data-label="Not prepared" data-pill="p-amber">
      <div class="row c1 brief-empty">
        <section class="panel">
          <div class="phead"><div class="badge">&#9787;</div><div><h2>Brief not prepared</h2><div class="sub">Sample Account November kickoff, Mon 16 Nov 10:00. Sources: CRM, Outlook calendar, approved news</div></div></div>
          <div class="body">
            <div class="kv-row"><span>Regional expansion SOW</span><span>70 days (61 to 90 days)</span></div>
            <div style="margin-top:12px"><button class="btn" type="button" data-prepare="november">Prepare brief</button></div>
          </div>
        </section>
      </div>
      <div class="row c1 brief-content" hidden>
        <section class="panel">
          <div class="phead"><div class="badge">&#9787;</div><div><h2>Meeting brief: Sample Account November kickoff</h2><div class="sub">Brief generated 12 Nov 2026 from approved sources. Five parts</div></div></div>
          <div class="body">
            <div class="kv-row"><span>1. Contact</span><span>Test contact H, regional lead (sample). Relationship: Developing</span></div>
            <div class="kv-row"><span>2. Account status</span><span>Regional expansion SOW ends 21 Jan 2027 (70 days). Open: November 1 (In Negotiation, EUR 220,000, close 15 Dec 2026)</span></div>
            <div class="kv-row"><span>3. Market news</span><span>Irish public-sector news (sample, Sample News Source B), 6 Nov 2026</span></div>
            <div class="kv-row"><span>4. Version 1 fit (AI-generated)</span><span>Process automation, OFF-PROC-03 (sample reference, Ireland public catalogue), for seller review</span></div>
            <div class="kv-row"><span>5. Seller action</span><span>Agree the kickoff agenda and the SOW renewal approach</span></div>
            <div class="lock">LinkedIn summary: pending DPIA sign-off.</div>
          </div>
        </section>
      </div>
    </div>

    </div>
    <div data-view-block="week" hidden>
    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#9638;</div><div><h2>This week's meetings (5)</h2><div class="sub">Customer meetings, 13 to 16 November. Open a meeting to view or prepare its brief</div></div></div>
        <div class="body">
          <div class="li"><div class="lead"><div class="time">Fri 13, 10:00</div><div><div class="t">Sample Account Alpha: discovery call</div><div class="m">Test contacts A and B</div></div></div><div class="actions"><span class="pill p-green">Brief ready</span><button class="btn sm" type="button" data-select-meeting="alpha">View brief</button></div></div>
          <div class="li"><div class="lead"><div class="time">Fri 13, 12:00</div><div><div class="t">Sample Account Lima: renewal call</div><div class="m">Renewal of 20 days</div></div></div><div class="actions"><span class="pill p-amber">Not prepared</span><button class="btn sm out" type="button" data-select-meeting="lima">Open and prepare</button></div></div>
          <div class="li"><div class="lead"><div class="time">Fri 13, 14:00</div><div><div class="t">Unmatched prospect call</div><div class="m">Domain not in CRM</div></div></div><div class="actions"><span class="pill p-red">No CRM match</span><button class="btn sm out" type="button" data-select-meeting="unmatched">Match to account</button></div></div>
          <div class="li"><div class="lead"><div class="time">Fri 13, 15:00</div><div><div class="t">Sample Account Mike: product review</div><div class="m">Develop Proposal opportunity linked</div></div></div><div class="actions"><span class="pill p-amber">Not prepared</span><button class="btn sm out" type="button" data-select-meeting="mike">Open and prepare</button></div></div>
          <div class="li"><div class="lead"><div class="time">Mon 16, 10:00</div><div><div class="t">Sample Account November: kickoff</div><div class="m">In Negotiation opportunity linked</div></div></div><div class="actions"><span class="pill p-grey">Not yet due</span><button class="btn sm out" type="button" data-select-meeting="november">Prepare early</button></div></div>
        </div>
      </section>
    </div>
    </div>

'@
Build-Page -file 'meetings.html' -title 'Meetings (wireframe)' -active 'meetings' -h1 'Meetings' -sub 'Select a customer meeting, then generate a focused preparation brief.' -cta '<a class="btn" href="#">Refresh preparation</a>' -body $meetBody

# ---------- PIPELINE ----------
$pipeBody = @'
    <div class="hero"><div><div class="hero-kicker">Reference date 12 November 2026</div><h2>Pipeline and Deal Health</h2><p>Opportunities that need judgement, evidence or action, limited to what your role can access.</p></div><div class="hero-cta"><a class="btn" href="#">View full pipeline &rarr;</a></div></div>

    <div class="kpi-grid">
      <div data-roles="seller" class="kpi-card accent-teal"><div class="kpi-ico">&#9650;</div><div class="kpi-body"><div class="kpi-val">10</div><div class="kpi-lbl">Your open opportunities</div></div><div class="kpi-side"><span class="trend up">EUR 804k + GBP 65k</span></div></div>
      <div data-roles="seller" class="kpi-card accent-red"><div class="kpi-ico">&#9888;</div><div class="kpi-body"><div class="kpi-val">1</div><div class="kpi-lbl">Need attention</div></div><div class="kpi-side"><span class="trend down">1 close date at risk</span></div></div>
      <div data-roles="seller" class="kpi-card accent-green"><div class="kpi-ico">&#10003;</div><div class="kpi-body"><div class="kpi-val">9</div><div class="kpi-lbl">On track</div></div><div class="kpi-side"><span class="trend up">90% of open</span></div></div>
    </div>

    <div class="kpi-grid">
      <div data-roles="manager" class="kpi-card accent-teal"><div class="kpi-ico">&#9650;</div><div class="kpi-body"><div class="kpi-val">15</div><div class="kpi-lbl">Team open opportunities</div></div><div class="kpi-side"><span class="trend flat">SELL-01 to 04</span></div></div>
      <div data-roles="manager" class="kpi-card accent-red"><div class="kpi-ico">&#9888;</div><div class="kpi-body"><div class="kpi-val">5</div><div class="kpi-lbl">Team exceptions</div></div><div class="kpi-side"><span class="trend down">Review this week</span></div></div>
      <div data-roles="manager" class="kpi-card accent-amber"><div class="kpi-ico">&#8634;</div><div class="kpi-body"><div class="kpi-val">EUR 1.28M + GBP 517k</div><div class="kpi-lbl">Team open value</div></div><div class="kpi-side"><span class="trend flat">Contracting currency</span></div></div>
      <div data-roles="manager" class="kpi-card accent-green"><div class="kpi-ico">&#10003;</div><div class="kpi-body"><div class="kpi-val">10</div><div class="kpi-lbl">On track</div></div><div class="kpi-side"><span class="trend up">67% of open</span></div></div>
    </div>

    <div class="kpi-grid">
      <div data-roles="leader" class="kpi-card accent-teal"><div class="kpi-ico">&#9650;</div><div class="kpi-body"><div class="kpi-val">20</div><div class="kpi-lbl">All open opportunities</div></div><div class="kpi-side"><span class="trend flat">All sellers</span></div></div>
      <div data-roles="leader" class="kpi-card accent-red"><div class="kpi-ico">&#9888;</div><div class="kpi-body"><div class="kpi-val">8</div><div class="kpi-lbl">Exceptions</div></div><div class="kpi-side"><span class="trend down">Across 6 sellers</span></div></div>
      <div data-roles="leader" class="kpi-card accent-amber"><div class="kpi-ico">&#8634;</div><div class="kpi-body"><div class="kpi-val">EUR 1.78M + GBP 666k</div><div class="kpi-lbl">Open value</div></div><div class="kpi-side"><span class="trend flat">Contracting currency</span></div></div>
      <div data-roles="leader" class="kpi-card accent-green"><div class="kpi-ico">&#10003;</div><div class="kpi-body"><div class="kpi-val">12</div><div class="kpi-lbl">On track</div></div><div class="kpi-side"><span class="trend up">60% of open</span></div></div>
    </div>

    <div class="row c1" data-roles="seller">
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Your open opportunities (10)</h2><div class="sub">Opportunities you own. One is flagged for attention. Click a theme on the right to filter</div></div><span class="spacer"></span><span class="meta" data-count></span></div>
        <div class="filters">
          <input class="inp" type="search" placeholder="Search opportunities or accounts" data-filter="q">
          <select class="sel" data-filter="sector"><option value="all">All sectors</option><option>Private Sector</option><option>Financial Services</option><option>Ireland Public Sector</option><option>UK Public Sector</option></select>
          <select class="sel" data-filter="stage"><option value="all">All stages</option><option>Discover</option><option>Qualify</option><option>Develop Proposal</option><option>In Negotiation</option></select>
          <select class="sel" data-filter="issue"><option value="all">All issue types</option><option>Close date at risk</option><option>Missing next action</option><option>No recent activity</option><option>On track</option></select>
          <button class="btn sm out" type="button" data-clear>Clear all filters</button>
        </div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Opportunity</th><th>Account</th><th>Stage</th><th>Estimated TCV</th><th>Expected close</th><th>Last activity</th><th>Status</th><th>Action</th></tr></thead>
          <tbody>
            <tr data-sector="Financial Services" data-stage="Qualify" data-issue="Close date at risk"><td><div class="strong">Sample Opportunity Bravo 1</div><div class="sm-t">OPP-1002</div></td><td>Sample Account Bravo</td><td>Qualify</td><td>EUR 120,000</td><td><input class="dateinp" type="date" value="2026-11-05"></td><td>9 Nov 2026</td><td><span class="pill p-red">Close date at risk</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="Private Sector" data-stage="Qualify" data-issue="On track"><td><div class="strong">Sample Opportunity Alpha 1</div><div class="sm-t">OPP-1001</div></td><td>Sample Account Alpha</td><td>Qualify</td><td>EUR 85,000</td><td><input class="dateinp" type="date" value="2026-12-15"></td><td>10 Nov 2026</td><td><span class="pill p-green">On track</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="Private Sector" data-stage="Qualify" data-issue="On track"><td><div class="strong">Sample Opportunity Alpha 4</div><div class="sm-t">OPP-1020</div></td><td>Sample Account Alpha</td><td>Qualify</td><td>EUR 27,000</td><td><input class="dateinp" type="date" value="2027-03-05"></td><td>4 Nov 2026</td><td><span class="pill p-green">On track</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="UK Public Sector" data-stage="Qualify" data-issue="On track"><td><div class="strong">Sample Opportunity Lima 1</div><div class="sm-t">OPP-1014</div></td><td>Sample Account Lima</td><td>Qualify</td><td>GBP 39,000</td><td><input class="dateinp" type="date" value="2026-12-10"></td><td>10 Nov 2026</td><td><span class="pill p-green">On track</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="Private Sector" data-stage="Discover" data-issue="On track"><td><div class="strong">Sample Opportunity Alpha 3</div><div class="sm-t">OPP-1019</div></td><td>Sample Account Alpha</td><td>Discover</td><td>EUR 38,000</td><td><input class="dateinp" type="date" value="2027-02-12"></td><td>5 Nov 2026</td><td><span class="pill p-green">On track</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="UK Public Sector" data-stage="Discover" data-issue="On track"><td><div class="strong">Sample Opportunity Lima 2</div><div class="sm-t">OPP-1017</div></td><td>Sample Account Lima</td><td>Discover</td><td>GBP 26,000</td><td><input class="dateinp" type="date" value="2027-01-29"></td><td>6 Nov 2026</td><td><span class="pill p-green">On track</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="Private Sector" data-stage="Develop Proposal" data-issue="On track"><td><div class="strong">Sample Opportunity Alpha 2</div><div class="sm-t">OPP-1018</div></td><td>Sample Account Alpha</td><td>Develop Proposal</td><td>EUR 64,000</td><td><input class="dateinp" type="date" value="2026-12-22"></td><td>8 Nov 2026</td><td><span class="pill p-green">On track</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="Financial Services" data-stage="Develop Proposal" data-issue="On track"><td><div class="strong">Sample Opportunity Mike 1</div><div class="sm-t">OPP-1015</div></td><td>Sample Account Mike</td><td>Develop Proposal</td><td>EUR 110,000</td><td><input class="dateinp" type="date" value="2026-12-18"></td><td>11 Nov 2026</td><td><span class="pill p-green">On track</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="Ireland Public Sector" data-stage="In Negotiation" data-issue="On track"><td><div class="strong">Sample Opportunity November 1</div><div class="sm-t">OPP-1016</div></td><td>Sample Account November</td><td>In Negotiation</td><td>EUR 220,000</td><td><input class="dateinp" type="date" value="2026-12-15"></td><td>9 Nov 2026</td><td><span class="pill p-green">On track</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="Private Sector" data-stage="In Negotiation" data-issue="On track"><td><div class="strong">Sample Opportunity Alpha 5</div><div class="sm-t">OPP-1021</div></td><td>Sample Account Alpha</td><td>In Negotiation</td><td>EUR 140,000</td><td><input class="dateinp" type="date" value="2026-12-04"></td><td>10 Nov 2026</td><td><span class="pill p-green">On track</span></td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
          </tbody>
        </table>
        </div>
      </section>
    </div>
    <div class="row c3" data-roles="seller">
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Deal-health insights (5)</h2><div class="sub">Your opportunities. Click a theme to filter the table</div></div></div>
        <div class="body">
          <div class="ins clickable" data-set-filter="issue|Close date at risk"><span class="num" style="background:var(--red-bg);color:var(--red)">1</span><span class="t">Opportunities with stale close dates</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|Missing next action"><span class="num" style="background:var(--grey-bg);color:var(--grey)">0</span><span class="t">Missing next actions</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|No recent activity"><span class="num" style="background:var(--grey-bg);color:var(--grey)">0</span><span class="t">No recent activity (over 21 days)</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--blue-bg);color:var(--blue)">0</span><span class="t">Approvals delayed (rule not in sample)</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|On track"><span class="num" style="background:var(--green-bg);color:var(--green)">9</span><span class="t">Opportunities on track</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|all"><span class="num" style="background:var(--teal-soft);color:var(--teal-ink)">&#8634;</span><span class="t"><strong>Show all opportunities (reset)</strong></span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9888;</div><div><h2>Your risk themes (2)</h2><div class="sub">From your open opportunities only</div></div></div>
        <div class="body">
          <div class="ins"><span class="num" style="background:var(--red-bg);color:var(--red)">1</span><span class="t">Close date in the past (Bravo 1)</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--amber-bg);color:var(--amber)">1</span><span class="t">Customer contact on Lima 2 is 6 days old</span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10003;</div><div><h2>Recommended actions (3)</h2><div class="sub">Tick off as you complete them</div></div></div>
        <div class="body">
          <div class="step"><span class="chk"></span><span>Reconfirm the Bravo 1 close date with the buyer</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Log a customer contact on Alpha 3 before 12 Nov</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Confirm the Alpha 5 negotiation timeline (close 4 Dec)</span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
    </div>
    <div class="row c1" data-roles="seller">
      <section class="panel">
        <div class="phead"><div class="badge">&#8635;</div><div><h2>Your recent material movements (2)</h2><div class="sub">Last 14 days (29 Oct to 12 Nov 2026). From audit history, sample</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Date</th><th>Opportunity</th><th>Account</th><th>Change</th><th>Previous to new</th><th>Source</th></tr></thead>
          <tbody>
            <tr><td>9 Nov 2026</td><td>Sample Opportunity Alpha 1</td><td>Sample Account Alpha</td><td>Estimated TCV</td><td>EUR 80,000 to 85,000</td><td><span class="src d365">Dynamics 365</span></td></tr>
            <tr><td>30 Oct 2026</td><td>Sample Opportunity Bravo 1</td><td>Sample Account Bravo</td><td>Close date moved</td><td>28 Oct to 5 Nov 2026</td><td><span class="src d365">Dynamics 365</span></td></tr>
          </tbody>
        </table>
        </div>
      </section>
    </div>

    <div class="row c1" data-roles="manager leader">
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Opportunities requiring attention: <span data-roles="manager">team (5)</span><span data-roles="leader">all sellers (8)</span></h2><div class="sub">Open opportunities with an exception. Managers see SELL-01 to 04. CCO, DCO and Admin see all sellers</div></div><span class="spacer"></span><span class="meta" data-count></span></div>
        <div class="filters">
          <input class="inp" type="search" placeholder="Search opportunities, accounts or owners" data-filter="q">
          <select class="sel" data-filter="sector"><option value="all">All sectors</option><option>Private Sector</option><option>Financial Services</option><option>Ireland Public Sector</option><option>UK Public Sector</option></select>
          <select class="sel" data-filter="stage"><option value="all">All stages</option><option>Discover</option><option>Qualify</option><option>Develop Proposal</option><option>In Negotiation</option></select>
          <select class="sel" data-filter="issue"><option value="all">All issue types</option><option>Close date at risk</option><option>Missing next action</option><option>No recent activity</option></select>
          <button class="btn sm out" type="button" data-clear>Clear all filters</button>
        </div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Opportunity</th><th>Account</th><th>Owner</th><th>Issue</th><th>Severity</th><th>Expected close</th><th>Stage</th><th>Action</th></tr></thead>
          <tbody>
            <tr data-sector="Financial Services" data-roles="manager leader" data-stage="Qualify" data-issue="Close date at risk"><td><div class="strong">Sample Opportunity Bravo 1</div><div class="sm-t">OPP-1002</div></td><td>Sample Account Bravo</td><td>Test Seller 01</td><td>Close date at risk</td><td><span class="pill p-red">High</span></td><td><input class="dateinp" type="date" value="2026-11-05"></td><td>Qualify</td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="UK Public Sector" data-roles="manager leader" data-stage="Develop Proposal" data-issue="Missing next action"><td><div class="strong">Sample Opportunity Delta 1</div><div class="sm-t">OPP-1004</div></td><td>Sample Account Delta</td><td>Test Seller 02</td><td>Missing next action</td><td><span class="pill p-amber">Medium</span></td><td><input class="dateinp" type="date" value="2026-12-04"></td><td>Develop Proposal</td><td><button class="btn sm out" type="button" data-review>Add action</button></td></tr>
            <tr data-sector="Private Sector" data-roles="manager leader" data-stage="In Negotiation" data-issue="No recent activity"><td><div class="strong">Sample Opportunity Echo 1</div><div class="sm-t">OPP-1005</div></td><td>Sample Account Echo</td><td>Test Seller 03</td><td>No recent activity</td><td><span class="pill p-amber">Medium</span></td><td><input class="dateinp" type="date" value="2026-11-30"></td><td>In Negotiation</td><td><button class="btn sm out" type="button" data-review>Add action</button></td></tr>
            <tr data-sector="UK Public Sector" data-roles="manager leader" data-stage="In Negotiation" data-issue="Close date at risk"><td><div class="strong">Sample Opportunity Golf 1</div><div class="sm-t">OPP-1007</div></td><td>Sample Account Golf</td><td>Test Seller 04</td><td>Close date at risk</td><td><span class="pill p-red">High</span></td><td><input class="dateinp" type="date" value="2026-11-10"></td><td>In Negotiation</td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="UK Public Sector" data-roles="manager leader" data-stage="Develop Proposal" data-issue="Missing next action"><td><div class="strong">Sample Opportunity Golf 2</div><div class="sm-t">OPP-1008</div></td><td>Sample Account Golf</td><td>Test Seller 04</td><td>Missing next action</td><td><span class="pill p-amber">Medium</span></td><td><input class="dateinp" type="date" value="2026-12-11"></td><td>Develop Proposal</td><td><button class="btn sm out" type="button" data-review>Add action</button></td></tr>
            <tr data-sector="Ireland Public Sector" data-roles="leader" data-stage="In Negotiation" data-issue="No recent activity"><td><div class="strong">Sample Opportunity India 1</div><div class="sm-t">OPP-1009</div></td><td>Sample Account Hotel</td><td>Test Seller 05</td><td>No recent activity</td><td><span class="pill p-amber">Medium</span></td><td><input class="dateinp" type="date" value="2026-12-08"></td><td>In Negotiation</td><td><button class="btn sm out" type="button" data-review>Add action</button></td></tr>
            <tr data-sector="UK Public Sector" data-roles="leader" data-stage="Discover" data-issue="Close date at risk"><td><div class="strong">Sample Opportunity Juliet 1</div><div class="sm-t">OPP-1011</div></td><td>Sample Account Juliet</td><td>Test Seller 06</td><td>Close date at risk</td><td><span class="pill p-red">High</span></td><td><input class="dateinp" type="date" value="2026-10-30"></td><td>Discover</td><td><button class="btn sm out" type="button" data-review>Review</button></td></tr>
            <tr data-sector="Ireland Public Sector" data-roles="leader" data-stage="Develop Proposal" data-issue="Missing next action"><td><div class="strong">Sample Opportunity Juliet 2</div><div class="sm-t">OPP-1012</div></td><td>Sample Account Kilo</td><td>Test Seller 06</td><td>Missing next action</td><td><span class="pill p-amber">Medium</span></td><td><input class="dateinp" type="date" value="2026-12-20"></td><td>Develop Proposal</td><td><button class="btn sm out" type="button" data-review>Add action</button></td></tr>
          </tbody>
        </table>
        </div>
      </section>
    </div>
    <div class="row c3" data-roles="manager leader">
      <section class="panel" data-roles="manager">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Team deal-health (5)</h2><div class="sub">Click a theme to filter the table</div></div></div>
        <div class="body">
          <div class="ins clickable" data-set-filter="issue|Close date at risk"><span class="num" style="background:var(--red-bg);color:var(--red)">2</span><span class="t">Stale close dates (Bravo 1, Golf 1)</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|Missing next action"><span class="num" style="background:var(--amber-bg);color:var(--amber)">2</span><span class="t">Missing next actions (Delta 1, Golf 2)</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|No recent activity"><span class="num" style="background:var(--amber-bg);color:var(--amber)">1</span><span class="t">No recent activity (Echo 1)</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|all"><span class="num" style="background:var(--teal-soft);color:var(--teal-ink)">&#8634;</span><span class="t"><strong>Show all opportunities (reset)</strong></span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
      <section class="panel" data-roles="leader">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>All-seller deal-health (5)</h2><div class="sub">Click a theme to filter the table</div></div></div>
        <div class="body">
          <div class="ins clickable" data-set-filter="issue|Close date at risk"><span class="num" style="background:var(--red-bg);color:var(--red)">3</span><span class="t">Stale close dates</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|Missing next action"><span class="num" style="background:var(--amber-bg);color:var(--amber)">3</span><span class="t">Missing next actions</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|No recent activity"><span class="num" style="background:var(--amber-bg);color:var(--amber)">2</span><span class="t">No recent activity</span><span class="chev">&rsaquo;</span></div>
          <div class="ins clickable" data-set-filter="issue|all"><span class="num" style="background:var(--teal-soft);color:var(--teal-ink)">&#8634;</span><span class="t"><strong>Show all opportunities (reset)</strong></span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10003;</div><div><h2>Recommended actions (3)</h2><div class="sub">Team follow-ups for this view</div></div></div>
        <div class="body">
          <div class="step"><span class="chk"></span><span>Reconfirm close dates past due with each owner</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Set next actions on Delta 1, Golf 2 and Juliet 2</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Review Echo 1 activity with Test Seller 03</span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
    </div>
    <div class="row c1" data-roles="manager leader">
      <section class="panel">
        <div class="phead"><div class="badge">&#8635;</div><div><h2>Team material movements (5)</h2><div class="sub">Last 14 days (29 Oct to 12 Nov 2026). From audit history, sample</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Date</th><th>Opportunity</th><th>Account</th><th>Owner</th><th>Change</th><th>Previous to new</th></tr></thead>
          <tbody>
            <tr><td>9 Nov 2026</td><td>Sample Opportunity Alpha 1</td><td>Sample Account Alpha</td><td>Test Seller 01</td><td>Estimated TCV</td><td>EUR 80,000 to 85,000</td></tr>
            <tr><td>6 Nov 2026</td><td>Sample Opportunity Echo 1</td><td>Sample Account Echo</td><td>Test Seller 03</td><td>Close date moved</td><td>20 Nov to 30 Nov 2026</td></tr>
            <tr><td>4 Nov 2026</td><td>Sample Opportunity Delta 1</td><td>Sample Account Delta</td><td>Test Seller 02</td><td>Next action moved</td><td>6 Nov to 9 Nov 2026</td></tr>
            <tr><td>2 Nov 2026</td><td>Sample Opportunity Delta 1</td><td>Sample Account Delta</td><td>Test Seller 02</td><td>Stage changed</td><td>Qualify to Develop Proposal</td></tr>
            <tr><td>30 Oct 2026</td><td>Sample Opportunity Bravo 1</td><td>Sample Account Bravo</td><td>Test Seller 01</td><td>Close date moved</td><td>28 Oct to 5 Nov 2026</td></tr>
          </tbody>
        </table>
        </div>
      </section>
    </div>



'@
Build-Page -file 'pipeline.html' -title 'Pipeline (wireframe)' -active 'pipeline' -h1 '' -sub 'Opportunities that need judgement, evidence or action, limited to what your role can access.' -cta '' -body $pipeBody

# ---------- RENEWALS ----------
$renBody = @'
    <div class="hero"><div><div class="hero-kicker">90-day window · reference date 12 November 2026</div><h2>Contract and Renewal Intelligence</h2><p>Contract and SOW events requiring commercial action, limited to what your role can access.</p></div><div class="hero-cta"><a class="btn" href="#">+ Create renewal action</a></div></div>

        <div class="row c1" data-roles="seller">
      <section class="panel">
        <div class="kpi-row">
          <div><div class="n">5</div><div class="l">Your renewals in the 90-day window</div></div>
          <div><div class="n">2</div><div class="l">30 days or less (red)</div></div>
          <div><div class="n">2</div><div class="l">31 to 60 days (amber)</div></div>
          <div><div class="n">1</div><div class="l">61 to 90 days (green)</div></div>
        </div>
      </section>
    </div>
    <div class="row c1" data-roles="manager">
      <section class="panel">
        <div class="kpi-row">
          <div><div class="n">9</div><div class="l">Team renewals in the 90-day window</div></div>
          <div><div class="n">3</div><div class="l">30 days or less (red)</div></div>
          <div><div class="n">3</div><div class="l">31 to 60 days (amber)</div></div>
          <div><div class="n">3</div><div class="l">61 to 90 days (green)</div></div>
        </div>
      </section>
    </div>
    <div class="row c1" data-roles="leader">
      <section class="panel">
        <div class="kpi-row">
          <div><div class="n">11</div><div class="l">Renewals in the 90-day window, all sellers</div></div>
          <div><div class="n">4</div><div class="l">30 days or less (red)</div></div>
          <div><div class="n">3</div><div class="l">31 to 60 days (amber)</div></div>
          <div><div class="n">4</div><div class="l">61 to 90 days (green)</div></div>
        </div>
      </section>
    </div>    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#9998;</div><div><h2>Your renewals by account (5)</h2><div class="sub">Sorted by days to contract end. Renewal owner is the Account Owner in Dynamics 365. Sources: Sirion, Kantata, Dynamics 365 (pending mapping)</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Account</th><th>Contract</th><th>Renewal owner</th><th>End date</th><th>Days</th><th>Action</th></tr></thead>
                    <tbody>
            <tr data-roles="seller manager leader"><td class="strong">Sample Account Alpha<div class="sm-t">Private Sector · calendar year</div></td><td>Managed services agreement</td><td>Test Seller 01</td><td>27 Nov 2026</td><td><span class="pill p-red">15</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="seller manager leader"><td class="strong">Sample Account Lima<div class="sm-t">UK Public Sector · FY ends 31 Mar</div></td><td>Fleet services SOW</td><td>Test Seller 01</td><td>2 Dec 2026</td><td><span class="pill p-red">20</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="leader"><td class="strong">Sample Account Juliet<div class="sm-t">UK Public Sector · FY ends 31 Mar</div></td><td>Interim services</td><td>Test Seller 06</td><td>3 Dec 2026</td><td><span class="pill p-red">21</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="manager leader"><td class="strong">Sample Account Echo<div class="sm-t">Private Sector · calendar year</div></td><td>Solution services</td><td>Test Seller 03</td><td>12 Dec 2026</td><td><span class="pill p-red">30</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="seller manager leader"><td class="strong">Sample Account Bravo<div class="sm-t">Financial Services · calendar year</div></td><td>Application support</td><td>Test Seller 01</td><td>27 Dec 2026</td><td><span class="pill p-amber">45</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="seller manager leader"><td class="strong">Sample Account Mike<div class="sm-t">Financial Services · calendar year</div></td><td>Product review licence</td><td>Test Seller 01</td><td>6 Jan 2027</td><td><span class="pill p-amber">55</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="manager leader"><td class="strong">Sample Account Foxtrot<div class="sm-t">Private Sector · calendar year</div></td><td>Data platform services</td><td>Test Seller 03</td><td>11 Jan 2027</td><td><span class="pill p-amber">60</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="seller manager leader"><td class="strong">Sample Account November<div class="sm-t">Ireland Public Sector · year ends 31 Dec</div></td><td>Regional expansion SOW</td><td>Test Seller 01</td><td>21 Jan 2027</td><td><span class="pill p-green">70</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="manager leader"><td class="strong">Sample Account Charlie<div class="sm-t">Ireland Public Sector · year ends 31 Dec</div></td><td>Business analysis SOW</td><td>Test Seller 02</td><td>26 Jan 2027</td><td><span class="pill p-green">75</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="leader"><td class="strong">Sample Account Kilo<div class="sm-t">Ireland Public Sector · year ends 31 Dec</div></td><td>Security services</td><td>Test Seller 06</td><td>2 Feb 2027</td><td><span class="pill p-green">82</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
            <tr data-roles="manager leader"><td class="strong">Sample Account Golf<div class="sm-t">UK Public Sector · FY ends 31 Mar</div></td><td>Cloud platform SOW</td><td>Test Seller 04</td><td>10 Feb 2027</td><td><span class="pill p-green">90</span></td><td><button class="btn sm out" type="button" data-status="Action created">Create renewal action</button></td></tr>
          </tbody>
        </table>
        </div>
        <div class="note">Public reminders run at 180, 120 and 60 days, so Sample Account Delta (UK Public, 120 days, outside the 90-day view) has a reminder due. Not listed: Sample Account Hotel (183 days), Sample Account India (no end date).</div>
      </section>
    </div>
    <div class="row c3">
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Delivery position</h2><div class="sub">Kantata (pending mapping)</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Active projects</span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span>Recognised revenue</span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span>Delivery health</span><span class="pill p-amber">Not connected</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Existing opportunity</h2><div class="sub">Sample Account Alpha, Dynamics 365</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Opportunity</span><span>Sample Opportunity Alpha 5</span></div>
          <div class="kv-row"><span>Stage</span><span>In Negotiation</span></div>
          <div class="kv-row"><span>Estimated close</span><span>4 Dec 2026</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9819;</div><div><h2>Customer engagement</h2><div class="sub">Sample Account Alpha</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Last meeting</span><span>10 Nov 2026</span></div>
          <div class="kv-row"><span>Next action</span><span>Prepare renewal proposal</span></div>
          <div class="kv-row"><span>Relationship health</span><span class="pill p-green">Strong</span></div>
        </div>
      </section>
    </div>
    <div class="row c3">
      <section class="panel">
        <div class="phead"><div class="badge">&#9888;</div><div><h2>Data exceptions (5)</h2><div class="sub">Correct before reporting</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Missing contract owner</span><span class="pill p-grey">0</span></div>
          <div class="kv-row"><span>End date not confirmed in Sirion</span><span class="pill p-amber">5</span></div>
          <div class="kv-row"><span>Contract with no end date</span><span class="pill p-grey">0</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#8635;</div><div><h2>Source freshness</h2><div class="sub">Last successful sync</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Sirion</span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span>Kantata</span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span>Dynamics 365</span><span>12 Nov, 06:30</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10003;</div><div><h2>Suggested actions (3)</h2><div class="sub">Confirm before acting</div></div></div>
        <div class="body">
          <div class="step"><span class="chk"></span><span>Engage Alpha and Lima on renewal approach</span></div>
          <div class="step"><span class="chk"></span><span>Confirm pricing and terms for Bravo</span></div>
          <div class="step"><span class="chk"></span><span>Schedule Mike renewal call (55 days)</span></div>
        </div>
      </section>
    </div>


'@
Build-Page -file 'renewals.html' -title 'Renewals (wireframe)' -active 'renewals' -h1 '' -sub 'Contract and SOW renewals in the next 90 days, limited to what your role can access.' -cta '' -body $renBody

# ---------- ACCOUNTS ----------
$accAlpha = @'
    <div class="banner">
      <div><div class="v" style="font-size:18px">Sample Account Alpha</div><div class="meta">Private Sector · Strategic account</div></div>
      <div><div class="k">Relationship health</div><div class="v"><span class="pill p-green">Strong</span></div></div>
      <div><div class="k">Account owner</div><div class="v">Test Seller 01<small>Sales</small></div></div>
      <div><div class="k">Plan status</div><div class="v"><span class="pill p-blue p-plain">Draft</span><small>Last updated 10 Nov 2026</small></div></div>
      <div><div class="k">Next review due</div><div class="v">15 Dec 2026</div></div>
    </div>
    <div class="summary-line">Next renewal: 27 Nov 2026 (15 days) · Open value EUR 354k across 5 opportunities · Last activity 10 Nov 2026 · 5 whitespace suggestions awaiting review</div>
    <div class="row c3">
      <section class="panel">
        <div class="phead"><div class="badge">&#9776;</div><div><h2>Current services (5)</h2><div class="sub">Live delivery (sample)</div></div></div>
        <div class="body">
          <div class="li"><div class="lead"><div class="rowicon">&#9776;</div><div><div class="t">Data platform review</div><div class="m">Advisory and reporting</div></div></div><span class="pill p-green">Live</span></div>
          <div class="li"><div class="lead"><div class="rowicon">&#9776;</div><div><div class="t">Reporting support</div><div class="m">Monthly reporting</div></div></div><span class="pill p-green">Live</span></div>
          <div class="li"><div class="lead"><div class="rowicon">&#9776;</div><div><div class="t">Managed support</div><div class="m">Service desk, business hours</div></div></div><span class="pill p-green">Live</span></div>
          <div class="li"><div class="lead"><div class="rowicon">&#9776;</div><div><div class="t">Cloud landing zone</div><div class="m">Setup and governance</div></div></div><span class="pill p-blue">Renewal planned</span></div>
          <div class="li"><div class="lead"><div class="rowicon">&#9776;</div><div><div class="t">Training programme</div><div class="m">Quarterly workshops</div></div></div><span class="pill p-grey">Scheduled</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Active opportunities (5 of 5)</h2><div class="sub">Open pipeline for this account, owned by you</div></div><a class="more" href="pipeline.html">View all</a></div>
        <div class="body">
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity Alpha 1</div><div class="m">Qualify · Close 15 Dec 2026</div></div></div><span class="strong">EUR 85k</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity Alpha 2</div><div class="m">Develop Proposal · Close 22 Dec 2026</div></div></div><span class="strong">EUR 64k</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity Alpha 3</div><div class="m">Discover · Close 12 Feb 2027</div></div></div><span class="strong">EUR 38k</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity Alpha 4</div><div class="m">Qualify · Close 5 Mar 2027</div></div></div><span class="strong">EUR 27k</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity Alpha 5</div><div class="m">In Negotiation · Close 4 Dec 2026</div></div></div><span class="strong">EUR 140k</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9819;</div><div><h2>Key stakeholders (5)</h2><div class="sub">Roles only. No inferred ratings</div></div></div>
        <div class="body">
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TA</div><div><div class="t">Test contact A</div><div class="m">Sponsor (sample)</div></div></div><span class="pill p-blue">Sponsor</span></div>
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TB</div><div><div class="t">Test contact B</div><div class="m">Technical lead (sample)</div></div></div><span class="pill p-blue">Technical</span></div>
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TC</div><div><div class="t">Test contact C</div><div class="m">Procurement (sample)</div></div></div><span class="pill p-grey">Procurement</span></div>
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TD</div><div><div class="t">Test contact D</div><div class="m">Finance (sample)</div></div></div><span class="pill p-grey">Finance</span></div>
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TE</div><div><div class="t">Test contact E</div><div class="m">Operations (sample)</div></div></div><span class="pill p-grey">Operations</span></div>
        </div>
      </section>
    </div>
    <details class="more-sec">
      <summary>Contracts, signals, initiatives, whitespace, risks, next actions and plan review (7 sections)</summary>
      <div class="row c3" style="margin-top:12px">
        <section class="panel">
          <div class="phead"><div class="badge">&#9632;</div><div><h2>Contracts and SOWs (5)</h2><div class="sub">Sirion end dates. Test entries</div></div></div>
          <div class="body">
            <div class="li"><div><div class="t">Managed services agreement</div><div class="m">End 27 Nov 2026</div></div><span class="pill p-red">15 days</span></div>
            <div class="li"><div><div class="t">Data platform SOW (sample)</div><div class="m">End 30 Jun 2027</div></div><span class="pill p-grey">230 days</span></div>
            <div class="li"><div><div class="t">Reporting SOW (sample)</div><div class="m">End 30 Sep 2027</div></div><span class="pill p-grey">322 days</span></div>
            <div class="li"><div><div class="t">Training SOW (sample)</div><div class="m">End 31 Mar 2028</div></div><span class="pill p-grey">505 days</span></div>
            <div class="li"><div><div class="t">Licence agreement (sample)</div><div class="m">End 31 Dec 2028</div></div><span class="pill p-grey">780 days</span></div>
          </div>
        </section>
        <section class="panel">
          <div class="phead"><div class="badge">&#9733;</div><div><h2>Customer and market signals (5)</h2><div class="sub">Approved sources only</div></div></div>
          <div class="body">
            <div class="li"><div class="lead"><div><div class="t">Sample news: data platform investment</div><div class="m">Sample News Source A · 9 Nov 2026</div></div></div><span class="pill p-blue">News</span></div>
            <div class="li"><div class="lead"><div><div class="t">Reporting automation interest</div><div class="m">Signal from contract notes · 11 Nov 2026</div></div></div><span class="pill p-grey">Signal</span></div>
            <div class="li"><div class="lead"><div><div class="t">New data lead appointed</div><div class="m">Potential sponsor (sample)</div></div></div><span class="pill p-grey">LinkedIn</span></div>
            <div class="li"><div class="lead"><div><div class="t">Budget cycle opens Q1 2027</div><div class="m">Account plan note · 10 Nov 2026</div></div></div><span class="pill p-grey">Signal</span></div>
            <div class="li"><div class="lead"><div><div class="t">Renewal conversation started</div><div class="m">Outlook thread · 3 Nov 2026</div></div></div><span class="pill p-blue">Outlook</span></div>
          </div>
        </section>
        <section class="panel">
          <div class="phead"><div class="badge">&#9819;</div><div><h2>Strategic initiatives (5)</h2><div class="sub">From the account plan</div></div></div>
          <div class="body">
            <div class="li"><div><div class="t">Data platform modernisation</div><div class="m">Sample initiative</div></div><span class="pill p-blue">In planning</span></div>
            <div class="li"><div><div class="t">Reporting automation</div><div class="m">Sample initiative</div></div><span class="pill p-green">Active</span></div>
            <div class="li"><div><div class="t">Managed support expansion</div><div class="m">Sample initiative</div></div><span class="pill p-blue">In planning</span></div>
            <div class="li"><div><div class="t">Training rollout</div><div class="m">Sample initiative</div></div><span class="pill p-green">Active</span></div>
            <div class="li"><div><div class="t">Cloud landing zone review</div><div class="m">Sample initiative</div></div><span class="pill p-grey">Paused</span></div>
          </div>
        </section>
      </div>
      <div class="row c2">
        <section class="panel">
          <div class="phead"><div class="badge">&#10022;</div><div><h2>Whitespace themes (5)</h2><div class="sub">AI-generated, for human review. Confirm or dismiss each one</div></div></div>
          <div class="body">
            <div class="li"><div><div class="t">Data and AI advisory</div><div class="m">Suggested OFF-DATA-01 (sample)</div></div><div class="actions"><span class="pill p-blue" data-state>AI generated</span><button class="btn sm" type="button" data-status="Confirmed">Confirm</button><button class="btn sm out" type="button" data-status="Dismissed">Dismiss</button></div></div>
            <div class="li"><div><div class="t">Additional managed services</div><div class="m">Suggested OFF-PROC-03 (sample)</div></div><div class="actions"><span class="pill p-blue" data-state>AI generated</span><button class="btn sm" type="button" data-status="Confirmed">Confirm</button><button class="btn sm out" type="button" data-status="Dismissed">Dismiss</button></div></div>
            <div class="li"><div><div class="t">Cloud security services</div><div class="m">Suggested OFF-CLOUD-02 (sample)</div></div><div class="actions"><span class="pill p-blue" data-state>AI generated</span><button class="btn sm" type="button" data-status="Confirmed">Confirm</button><button class="btn sm out" type="button" data-status="Dismissed">Dismiss</button></div></div>
            <div class="li"><div><div class="t">Training and enablement</div><div class="m">Suggested OFF-PROC-03 (sample)</div></div><div class="actions"><span class="pill p-blue" data-state>AI generated</span><button class="btn sm" type="button" data-status="Confirmed">Confirm</button><button class="btn sm out" type="button" data-status="Dismissed">Dismiss</button></div></div>
            <div class="li"><div><div class="t">Industry solutions</div><div class="m">Suggested OFF-DATA-01 (sample)</div></div><div class="actions"><span class="pill p-blue" data-state>AI generated</span><button class="btn sm" type="button" data-status="Confirmed">Confirm</button><button class="btn sm out" type="button" data-status="Dismissed">Dismiss</button></div></div>
          </div>
        </section>
        <section class="panel">
          <div class="phead"><div class="badge">&#9888;</div><div><h2>Risks and considerations (5)</h2><div class="sub">Sample risks</div></div></div>
          <div class="body">
            <div class="li"><div><div class="t">Budget approval not yet scheduled</div><div class="m">Sample risk</div></div><span class="pill p-orange">High</span></div>
            <div class="li"><div><div class="t">Decision timeline uncertain</div><div class="m">Sample risk</div></div><span class="pill p-amber">Medium</span></div>
            <div class="li"><div><div class="t">Resource constraints</div><div class="m">Sample risk</div></div><span class="pill p-green">Low</span></div>
            <div class="li"><div><div class="t">Competing supplier in data platform</div><div class="m">Sample risk</div></div><span class="pill p-amber">Medium</span></div>
            <div class="li"><div><div class="t">Dependency on third-party integration</div><div class="m">Sample risk</div></div><span class="pill p-green">Low</span></div>
          </div>
        </section>
      </div>
      <div class="row c2">
        <section class="panel">
          <div class="phead"><div class="badge">&#10003;</div><div><h2>Next actions (5)</h2><div class="sub">Dated, owned by you</div></div></div>
          <div class="body">
            <div class="kv-row"><span>Confirm renewal approach with Test contact A</span><span class="strong">20 Nov</span></div>
            <div class="kv-row"><span>Review data platform scope before renewal</span><span class="strong">1 Dec</span></div>
            <div class="kv-row"><span>Update account plan with latest signals</span><span class="strong">10 Dec</span></div>
            <div class="kv-row"><span>Prepare executive briefing for Test contact B</span><span class="strong">15 Dec</span></div>
            <div class="kv-row"><span>Share reporting case study</span><span class="strong">18 Dec</span></div>
          </div>
        </section>
        <section class="panel">
          <div class="phead"><div class="badge">&#9998;</div><div><h2>Plan review (3)</h2><div class="sub">Sections to complete before the next review</div></div></div>
          <div class="body">
            <div class="kv-row"><span>Stakeholder roles confirmed</span><span class="pill p-green">Complete</span></div>
            <div class="kv-row"><span>Whitespace suggestions reviewed</span><span class="pill p-amber">3 of 5 open</span></div>
            <div class="kv-row"><span>Next review date set</span><span class="pill p-green">Complete</span></div>
          </div>
        </section>
      </div>
    </details>
'@
. (Join-Path $scratch 'accounts_gen2.ps1')
Build-Page -file 'accounts.html' -title 'Accounts (wireframe)' -active 'accounts' -h1 '' -sub 'Understand your account, identify opportunities and drive growth.' -cta '<button class="btn" type="button" data-edit-plan>Update account plan</button>' -body $accBody -searchText 'Ask Copilot a question about this account...'

# ---------- TEAM ACTIVITY (Manager view) ----------
$teamBody = @'
    <div class="hero"><div><div class="hero-kicker">Manager and leadership view</div><h2>Team Activity</h2><p>Monitor customer meetings, contracts at risk, renewals and pipeline activity for your team.</p></div></div>

    <div data-roles="seller"><section class="panel"><div class="lock">Team activity is available to Managers, CCO, DCO and Admin. Sellers see their own records in Notifications, Meetings, Pipeline and Renewals.</div></section></div>

<div data-roles="manager leader">
<div class="row c1">
      <section class="panel">
        <div class="kpi-row" data-roles="manager">
          <div class="kpi-link" data-scroll-to="t-meet"><div class="n">6</div><div class="l">Customer meetings, next 7 days (matched). View</div></div>
          <div class="kpi-link" data-scroll-to="t-risk"><div class="n">3</div><div class="l">Contracts at risk (30 days or less). View</div></div>
          <div class="kpi-link" data-scroll-to="t-team"><div class="n">9</div><div class="l">Renewals in the 90-day window. View</div></div>
          <div class="kpi-link" data-scroll-to="t-team"><div class="n">EUR 530k + GBP 452k</div><div class="l">Open value with a pipeline exception. View</div></div>
        </div>
        <div class="kpi-row" data-roles="leader">
          <div class="kpi-link" data-scroll-to="t-meet"><div class="n">6</div><div class="l">Customer meetings, next 7 days (matched). View</div></div>
          <div class="kpi-link" data-scroll-to="t-risk"><div class="n">4</div><div class="l">Contracts at risk (30 days or less). View</div></div>
          <div class="kpi-link" data-scroll-to="t-team"><div class="n">11</div><div class="l">Renewals in the 90-day window. View</div></div>
          <div class="kpi-link" data-scroll-to="t-team"><div class="n">EUR 990k + GBP 517k</div><div class="l">Open value with a pipeline exception. View</div></div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel" id="t-meet">
        <div class="phead"><div class="badge">&#9638;</div><div><h2>Customer meetings booked (6)</h2><div class="sub">Next 7 days: customer, topic and owner</div></div></div>
        <div class="body">
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov, 10:00</div><div><div class="t">Sample Account Alpha · Discovery call</div><div class="m">Test Seller 01</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov, 12:00</div><div><div class="t">Sample Account Lima · Renewal call</div><div class="m">Test Seller 01</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov, 15:00</div><div><div class="t">Sample Account Mike · Product review</div><div class="m">Test Seller 01</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov, 11:00</div><div><div class="t">Sample Account Charlie · Renewal options</div><div class="m">Test Seller 02</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Mon 16 Nov, 10:00</div><div><div class="t">Sample Account Echo · Solution workshop</div><div class="m">Test Seller 03</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Tue 17 Nov, 15:00</div><div><div class="t">Sample Account Golf · Account review</div><div class="m">Test Seller 04</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="note">Not counted: one unmatched prospect call (Test Seller 01, 13 Nov). No CRM match.</div>
        </div>
      </section>
      <section class="panel" id="t-risk">
        <div class="phead"><div class="badge">&#9888;</div><div><h2>Contracts ending within 60 days (<span data-roles="manager">6</span><span data-roles="leader">7</span>)</h2><div class="sub">Team contracts. Red 30 days or less, amber 31 to 60</div></div></div>
        <div class="body">
          <div class="li"><div class="lead"><div><div class="t">Sample Account Alpha</div><div class="m">Test Seller 01 · End 27 Nov 2026 · No open exception</div></div></div><span class="pill p-red">15 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Lima</div><div class="m">Test Seller 01 · End 2 Dec 2026 · No open exception</div></div></div><span class="pill p-red">20 days</span></div>
          <div class="li" data-roles="leader"><div class="lead"><div><div class="t">Sample Account Juliet</div><div class="m">Test Seller 06 · End 3 Dec 2026 · Open exception on OPP-1011</div></div></div><span class="pill p-red">21 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Echo</div><div class="m">Test Seller 03 · End 12 Dec 2026 · Open exception on OPP-1005</div></div></div><span class="pill p-red">30 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Bravo</div><div class="m">Test Seller 01 · End 27 Dec 2026 · Open exception on OPP-1002</div></div></div><span class="pill p-amber">45 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Mike</div><div class="m">Test Seller 01 · End 6 Jan 2027 · No open exception</div></div></div><span class="pill p-amber">55 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Foxtrot</div><div class="m">Test Seller 03 · End 11 Jan 2027 · No open exception</div></div></div><span class="pill p-amber">60 days</span></div>
        </div>
      </section>
    </div>
    <div class="row c1">
      <section class="panel" id="t-team">
        <div class="phead"><div class="badge">&#9819;</div><div><h2>Team members (<span data-roles="manager">4</span><span data-roles="leader">6</span>)</h2><div class="sub">Open pipeline, exceptions, meetings, renewals and field changes. Flags suggest coaching focus</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Seller</th><th>Team</th><th>Open opps</th><th>Exceptions</th><th>Meetings, 7 days</th><th>Renewals, 90 days</th><th>Changes, 14 days</th><th>Flag</th><th>Action</th></tr></thead>
          <tbody>
            <tr data-roles="manager leader"><td class="strong">Test Seller 01</td><td>Manager 01</td><td>10</td><td>1</td><td>3</td><td>5</td><td>2</td><td><span class="pill p-amber" data-state>Watch: 10 open</span></td><td><button class="btn sm out" type="button" data-status="Action assigned">Assign action</button></td></tr>
            <tr data-roles="manager leader"><td class="strong">Test Seller 02</td><td>Manager 01</td><td>2</td><td>1</td><td>1</td><td>1</td><td>2</td><td><span class="pill p-green" data-state>On track</span></td><td><button class="btn sm out" type="button" data-status="Action assigned">Assign action</button></td></tr>
            <tr data-roles="manager leader"><td class="strong">Test Seller 03</td><td>Manager 01</td><td>1</td><td>1</td><td>1</td><td>2</td><td>1</td><td><span class="pill p-green" data-state>On track</span></td><td><button class="btn sm out" type="button" data-status="Action assigned">Assign action</button></td></tr>
            <tr data-roles="manager leader"><td class="strong">Test Seller 04</td><td>Manager 01</td><td>2</td><td>2</td><td>1</td><td>1</td><td>0</td><td><span class="pill p-red" data-state>Review: 2 exceptions</span></td><td><button class="btn sm out" type="button" data-status="Action assigned">Assign action</button></td></tr>
            <tr data-roles="leader"><td class="strong">Test Seller 05</td><td>Other team</td><td>2</td><td>1</td><td>0</td><td>0</td><td>0</td><td><span class="pill p-green" data-state>On track</span></td><td><button class="btn sm out" type="button" data-status="Action assigned">Assign action</button></td></tr>
            <tr data-roles="leader"><td class="strong">Test Seller 06</td><td>Other team</td><td>3</td><td>2</td><td>0</td><td>2</td><td>0</td><td><span class="pill p-red" data-state>Review: 2 exceptions</span></td><td><button class="btn sm out" type="button" data-status="Action assigned">Assign action</button></td></tr>
          </tbody>
        </table>
        </div>
        <div class="note">Manager view shows SELL-01 to SELL-04. CCO, DCO and Admin see all six sellers. Team membership is a test assumption until AR-01 is confirmed.</div>
      </section>
    </div>
    <div class="row c1" data-roles="manager">
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Team by sector</h2><div class="sub">Your team's open value, exceptions and renewals in the 90-day window. Values stay in contracting currency</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Sector</th><th>Open value</th><th>Exceptions</th><th>Renewals, 90 days</th><th>Reminder lead times</th></tr></thead>
          <tbody>
            <tr><td class="strong">Private Sector</td><td>EUR 764k</td><td>1</td><td>3</td><td>90, 60, 30 days</td></tr>
            <tr><td class="strong">Financial Services</td><td>EUR 230k</td><td>1</td><td>2</td><td>90, 60, 30 days</td></tr>
            <tr><td class="strong">Ireland Public Sector</td><td>EUR 284k</td><td>0</td><td>2</td><td>180, 120, 60 days</td></tr>
            <tr><td class="strong">UK Public Sector</td><td>GBP 517k</td><td>3</td><td>2</td><td>180, 120, 60 days</td></tr>
          </tbody>
        </table>
        </div>
      </section>
    </div>
    <div class="row c1" data-roles="leader">
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>All sellers by sector</h2><div class="sub">Open value, exceptions and renewals in the 90-day window for every sector. Public sectors use 180, 120 and 60-day reminders</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Sector</th><th>Open value</th><th>Exceptions</th><th>Renewals, 90 days</th><th>Reminder lead times</th></tr></thead>
          <tbody>
            <tr><td class="strong">Private Sector</td><td>EUR 806k</td><td>1</td><td>3</td><td>90, 60, 30 days</td></tr>
            <tr><td class="strong">Financial Services</td><td>EUR 230k</td><td>1</td><td>2</td><td>90, 60, 30 days</td></tr>
            <tr><td class="strong">Ireland Public Sector</td><td>EUR 744k</td><td>2</td><td>3</td><td>180, 120, 60 days</td></tr>
            <tr><td class="strong">UK Public Sector</td><td>GBP 666k</td><td>4</td><td>3</td><td>180, 120, 60 days</td></tr>
          </tbody>
        </table>
        </div>
      </section>
    </div>
    <div class="row c1">
      <section class="panel" id="t-ins">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Insights (4)</h2><div class="sub">Generated from pipeline, exceptions and audit history. Review before acting</div></div></div>
        <div class="body">
          <div class="ins" data-roles="leader"><span class="num" style="background:var(--red-bg);color:var(--red)">!</span><span class="t"><strong>EUR 990k and GBP 517k of open value has an exception across all sellers</strong><div class="meta">Adds SELL-05 (India 1) and SELL-06 (Juliet 1 and Juliet 2) to the team total</div></span><span class="pill p-red">Act this week</span></div>
          <div class="ins" data-roles="manager"><span class="num" style="background:var(--red-bg);color:var(--red)">!</span><span class="t"><strong>EUR 530k and GBP 452k of open value has an exception</strong><div class="meta">Across four sellers: OPP-1002, 1004, 1005, 1007 and 1008</div></span><span class="pill p-red">Act this week</span></div>
          <div class="ins" data-roles="leader"><span class="num" style="background:var(--red-bg);color:var(--red)">4</span><span class="t"><strong>Four contracts end within 30 days</strong><div class="meta">Alpha (15 days), Lima (20 days), Juliet (21 days) and Echo (30 days)</div></span><span class="pill p-red">Act this week</span></div>
          <div class="ins" data-roles="manager"><span class="num" style="background:var(--red-bg);color:var(--red)">3</span><span class="t"><strong>Three contracts end within 30 days</strong><div class="meta">Alpha (15 days), Lima (20 days) and Echo (30 days). Confirm renewal approach</div></span><span class="pill p-red">Act this week</span></div>
          <div class="ins"><span class="num" style="background:var(--amber-bg);color:var(--amber)">2</span><span class="t"><strong>Two of five recent changes moved a close date later</strong><div class="meta">OPP-1002 and OPP-1005. Check forecast before month end</div></span><span class="pill p-amber">Watch</span></div>
          <div class="ins"><span class="num" style="background:var(--blue-bg);color:var(--blue)">6</span><span class="t"><strong>Six matched customer meetings in the next 7 days</strong><div class="meta">Three for Test Seller 01. Prepare briefs one hour before each start</div></span><span class="pill p-blue">Info</span></div>
        </div>
      </section>
    </div>
</div>
'@
Build-Page -file 'team.html' -title 'Team activity (wireframe)' -active 'team' -h1 '' -sub "Monitor customer meetings, contracts at risk, renewals and pipeline activity for your team." -cta '' -body $teamBody -userName 'Test Manager 01' -userRole 'Manager' -initials 'TM' -searchText "Ask Copilot about your team's pipeline, renewals or meetings..."

# ---------- SETTINGS ----------
$setBody = @'
    <div class="hero"><div><div class="hero-kicker">Signed in as Test Seller 01</div><h2>Settings</h2><p>Connect your applications. Each connection shows only the records you can access.</p></div></div>

    <div class="kpi-grid">
      <div class="kpi-card accent-green"><div class="kpi-ico">&#10003;</div><div class="kpi-body"><div class="kpi-val">3</div><div class="kpi-lbl">Connected</div></div><div class="kpi-side"><span class="trend up">Outlook, Teams, Dynamics 365</span></div></div>
      <div class="kpi-card accent-amber"><div class="kpi-ico">&#8634;</div><div class="kpi-body"><div class="kpi-val">3</div><div class="kpi-lbl">Pending mapping or DPIA</div></div><div class="kpi-side"><span class="trend flat">Sirion, Kantata, LinkedIn</span></div></div>
      <div class="kpi-card accent-teal"><div class="kpi-ico">&#9733;</div><div class="kpi-body"><div class="kpi-val">1</div><div class="kpi-lbl">Awaiting source approval</div></div><div class="kpi-side"><span class="trend flat">Market intelligence</span></div></div>
    </div>

    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9919;</div><div><h2>Sign-in</h2><div class="sub">Single sign-on for all integrations</div></div><span class="spacer"></span><span class="pill p-green">Connected</span></div>
        <div class="body">
          <div class="kv">
            <div>Method</div><div>Single sign-on (Microsoft Entra ID)</div>
            <div>Signed in as</div><div>Test Seller 01 (SELL-01)</div>
            <div>Role</div><div>Seller</div>
            <div>Access basis</div><div>Own records only. Access is per user</div>
          </div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9819;</div><div><h2>Your access</h2><div class="sub">Set by role in the security matrix (step B6)</div></div></div>
        <div class="body">
          <div class="kv">
            <div>Seller</div><div>Own records only</div>
            <div>Manager</div><div>Own and team records. Team activity section</div>
            <div>Sector lead</div><div>Own sector only (sector map)</div>
          </div>
          <div class="grow"></div>
          <div class="lock">Integrations return only records the signed-in user can access, including for the Meeting Brief agent.</div>
        </div>
      </section>
    </div>
    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#9881;</div><div><h2>Integrations (7)</h2><div class="sub">Status and scope for each connection. Each shows only your records</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Integration</th><th>Scope for you</th><th>Last sync</th><th>Status</th><th>Action</th></tr></thead>
          <tbody>
            <tr><td class="strong">Outlook</td><td>Your calendar and mail context</td><td>12 Nov, 07:00</td><td><span class="pill p-green">Connected</span></td><td><button class="btn sm out" type="button">Manage</button></td></tr>
            <tr><td class="strong">Microsoft Teams</td><td>Your chats and channels. Alerts to your own chat</td><td>12 Nov, 07:00</td><td><span class="pill p-green">Connected</span></td><td><button class="btn sm out" type="button">Manage</button></td></tr>
            <tr><td class="strong">Dynamics 365 Sales</td><td>Accounts you own; opportunities where you are the owner</td><td>12 Nov, 06:30</td><td><span class="pill p-green">Connected</span></td><td><button class="btn sm out" type="button">Manage</button></td></tr>
            <tr><td class="strong">Sirion</td><td>Contracts for accounts you own in Dynamics 365</td><td>Not connected</td><td><span class="pill p-amber">Pending mapping</span></td><td><button class="btn sm" type="button" disabled>Awaiting step 5.1</button></td></tr>
            <tr><td class="strong">Kantata</td><td>Delivery and backlog for accounts you own</td><td>Not connected</td><td><span class="pill p-amber">Pending mapping</span></td><td><button class="btn sm" type="button" disabled>Awaiting step 5.1</button></td></tr>
            <tr><td class="strong">LinkedIn Sales Navigator</td><td>Contacts linked to your accounts. Signed fields only</td><td>Via Dynamics 365</td><td><span class="pill p-amber">Pending DPIA</span></td><td><button class="btn sm" type="button" disabled>Awaiting DPIA</button></td></tr>
            <tr><td class="strong">Market intelligence</td><td>Approved news linked to your accounts</td><td>Not connected</td><td><span class="pill p-amber">Source to confirm</span></td><td><button class="btn sm" type="button" disabled>Awaiting approval</button></td></tr>
          </tbody>
        </table>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9993;</div><div><h2>Reminders and digests (9)</h2><div class="sub">Moved from Notifications. Applies to your summaries and alerts</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Channels</span><span>Email and Teams on</span></div>
          <div class="kv-row"><span>Delivery time</span><span>08:00 (local time)</span></div>
          <div class="kv-row"><span>Working days</span><span>Monday to Friday</span></div>
          <div class="kv-row"><span>Quiet hours</span><span>19:00 to 07:00</span></div>
          <div class="kv-row"><span>Time zone</span><span>Europe/Dublin</span></div>
          <div class="kv-row"><span>Summary scope</span><span>My customers and deals</span></div>
          <div class="kv-row"><span>Daily cap</span><span>10 non-critical items (proposed)</span></div>
          <div class="kv-row"><span>Snooze duration</span><span>1 day</span></div>
          <div class="kv-row"><span>Severity threshold</span><span>Medium and above</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10003;</div><div><h2>Access log (5)</h2><div class="sub">Sample: recent integration reads for your account</div></div></div>
        <div class="body">
          <div class="kv-row"><span>12 Nov, 07:00</span><span>Outlook calendar read (own)</span></div>
          <div class="kv-row"><span>12 Nov, 06:30</span><span>Dynamics 365 accounts read (own)</span></div>
          <div class="kv-row"><span>11 Nov, 18:02</span><span>Teams chat read (own)</span></div>
          <div class="kv-row"><span>11 Nov, 16:45</span><span>Dynamics 365 opportunities read (own)</span></div>
          <div class="kv-row"><span>11 Nov, 09:10</span><span>Outlook mail context read (own)</span></div>
        </div>
      </section>
    </div>
'@
Build-Page -file 'settings.html' -title 'Settings (wireframe)' -active 'settings' -h1 '' -sub 'Connect your applications. Each connection shows only the records you can access.' -cta '' -body $setBody -searchText 'Search settings...'
. (Join-Path $scratch 'sectors_gen.ps1')














