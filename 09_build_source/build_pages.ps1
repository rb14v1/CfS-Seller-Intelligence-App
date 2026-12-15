$ErrorActionPreference = 'Stop'
$scratch = Split-Path -Parent $MyInvocation.MyCommand.Path
$proj = "C:\Users\szkubyb\OneDrive - Version 1\Desktop\Commercial Operations\Copilot for Sales\CfS Seller Intelligence App\08_preview"
$css = (Get-Content -LiteralPath (Join-Path $proj 'styles.css') -Raw -Encoding utf8) + "`n" + (Get-Content -LiteralPath (Join-Path $scratch 'extra.css') -Raw -Encoding utf8)
$logo = [Convert]::ToBase64String([IO.File]::ReadAllBytes('C:\Users\szkubyb\OneDrive - Version 1\Documents\Old Laptop Backup\Version 1 Logo.png'))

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
  $setCls = if ($active -eq 'settings') { ' class="on"' } else { '' }
  return @"
<aside>
  <div class="brand"><img class="logo" alt="Version 1" src="data:image/png;base64,$logo"></div>
  <div class="brand-sub">Seller Intelligence</div>
  <nav class="menu">
$menu    <div class="sep"></div>
    <a$teamCls href="team.html"><span class="ic">&#9819;</span>Team activity</a>
  </nav>
  <div class="side-foot">
    <nav class="menu">
      <a href="https://copilot.cloud.microsoft/agents/saleschat" target="_blank" rel="noopener"><span class="ic">&#10022;</span>Ask Copilot</a>
      <a$setCls href="settings.html"><span class="ic">&#9881;</span>Settings</a>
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
    <div class="user"><div class="avatar">$initials</div><div><div class="n">$userName</div><div class="r">$userRole</div></div></div>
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
    <div class="page-head">
      <div><h1>$h1</h1><p>$sub</p></div>
      $ctaHtml
    </div>
$body
    <div class="foot">Conceptual future-state mock-up with sample data. Not final product UI.</div>
  </div>
</main>
</div>
</body>
</html>
"@
  Set-Content -LiteralPath (Join-Path $proj $file) -Value $html -Encoding utf8
  "built $file"
}

# Tile helpers: every list tile shows 5 or more rows and states its total in the header
function Li([string]$lead, [string]$title, [string]$meta, [string]$right) {
  return "<div class=""li""><div class=""lead""><div><div class=""t"">$title</div><div class=""m"">$meta</div></div></div>$right</div>"
}

# ---------- SELLER HOME (Test Seller 01, own records only) ----------
$homeBody = @'
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9638;</div><div><h2>Today's meetings (5)</h2><div class="sub">Friday 13 November. Your own customer meetings</div></div><a class="more" href="meetings.html">View all &rsaquo;</a></div>
        <div class="body">
          <div class="li"><div class="lead"><div class="time">09:00 to 10:00</div><div><div class="t">Internal planning</div><div class="m">Internal only. Excluded from selection</div></div></div><span class="pill p-grey p-plain">Excluded</span></div>
          <div class="li"><div class="lead"><div class="time">10:00 to 11:00</div><div><div class="t">Sample Account Alpha: discovery call</div><div class="m">Test contacts A and B · Outlook</div></div></div><a class="btn sm" href="meetings.html">Prepare</a></div>
          <div class="li"><div class="lead"><div class="time">12:00 to 13:00</div><div><div class="t">Sample Account Lima: renewal call</div><div class="m">Renewal of 20 days · Teams</div></div></div><a class="btn sm" href="meetings.html">Prepare</a></div>
          <div class="li"><div class="lead"><div class="time">14:00 to 15:00</div><div><div class="t">Unmatched prospect call</div><div class="m">Domain not in CRM. Brief not generated</div></div></div><span class="pill p-red">No CRM match</span></div>
          <div class="li"><div class="lead"><div class="time">15:00 to 16:00</div><div><div class="t">Sample Account Mike: product review</div><div class="m">Develop Proposal opportunity linked</div></div></div><a class="btn sm" href="meetings.html">Prepare</a></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Your opportunities (5 of 10)</h2><div class="sub">Open opportunities where you are the owner</div></div><a class="more" href="pipeline.html">View all &rsaquo;</a></div>
        <div class="body">
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity Bravo 1</div><div class="m">Sample Account Bravo · Qualify · EUR 120,000 · Close 5 Nov 2026</div></div></div><div style="display:flex;gap:8px;align-items:center"><span class="pill p-red">Close date at risk</span></div></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity November 1</div><div class="m">Sample Account November · In Negotiation · EUR 220,000 · Close 15 Dec 2026</div></div></div><span class="pill p-green">On track</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity Mike 1</div><div class="m">Sample Account Mike · Develop Proposal · EUR 110,000 · Close 18 Dec 2026</div></div></div><span class="pill p-green">On track</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity Alpha 1</div><div class="m">Sample Account Alpha · Qualify · EUR 85,000 · Close 15 Dec 2026</div></div></div><span class="pill p-green">On track</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Opportunity Lima 1</div><div class="m">Sample Account Lima · Qualify · EUR 45,000 · Close 10 Dec 2026</div></div></div><span class="pill p-green">On track</span></div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#8635;</div><div><h2>Renewals, next 90 days (5)</h2><div class="sub">Bands from contract end date. Test entries</div></div><a class="more" href="renewals.html">View all &rsaquo;</a></div>
        <div class="body">
          <div class="li"><div class="lead"><div><div class="t">Sample Account Alpha</div><div class="m">End 27 Nov 2026 · 15 days</div></div></div><span class="pill p-red">30 days or less</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Lima</div><div class="m">End 2 Dec 2026 · 20 days</div></div></div><span class="pill p-red">30 days or less</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Bravo</div><div class="m">End 27 Dec 2026 · 45 days</div></div></div><span class="pill p-amber">31 to 60 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Mike</div><div class="m">End 6 Jan 2027 · 55 days</div></div></div><span class="pill p-amber">31 to 60 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account November</div><div class="m">End 21 Jan 2027 · 70 days</div></div></div><span class="pill p-green">61 to 90 days</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10003;</div><div><h2>Actions due (5)</h2><div class="sub">Generated from your open alerts and renewals</div></div><a class="more" href="#">View all &rsaquo;</a></div>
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
        <div class="body">
          <div class="li"><div class="lead"><div><div class="t">Sample news: data platform investment</div><div class="m">Sample Account Alpha · Sample News Source A · 9 Nov 2026</div></div></div><span class="src news">OFF-DATA-01 (suggested)</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample news: fleet modernisation</div><div class="m">Sample Account Lima · Sample News Source B · 8 Nov 2026</div></div></div><span class="src news">OFF-CLOUD-02 (suggested)</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample news: analytics hiring</div><div class="m">Sample Account Mike · Sample News Source A · 10 Nov 2026</div></div></div><span class="src news">OFF-DATA-01 (suggested)</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample news: regional expansion</div><div class="m">Sample Account November · Sample News Source B · 6 Nov 2026</div></div></div><span class="src news">OFF-PROC-03 (suggested)</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample news: contract review</div><div class="m">Sample Account Bravo · Sample News Source A · 4 Nov 2026</div></div></div><span class="src news">OFF-PROC-03 (suggested)</span></div>
        </div>
      </section>
    </div>
'@
Build-Page -file 'seller_home.html' -title 'Seller Home (wireframe)' -active 'home' -h1 'Seller Home' -sub 'Your customer and commercial priorities for today. Your own records only.' -cta '' -body $homeBody

# ---------- NOTIFICATIONS ----------
$notifBody = @'
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9685;</div><div><h2>Today's notifications (7)</h2><div class="sub">Alerts raised by the rule checks for your records</div></div><a class="more" href="#">Show all</a></div>
        <div class="body">
          <div class="li"><div class="lead"><div class="rowicon">&#9638;</div><div><div class="t">Control: DPIA not signed</div><div class="m">LinkedIn summary pending · Named control owner · 2 hours ago</div></div></div><span class="pill p-red">Critical</span></div>
          <div class="li"><div class="lead"><div class="rowicon">&#9650;</div><div><div class="t">Close date at risk</div><div class="m">Sample Opportunity Bravo 1 · Expected close 5 Nov 2026</div></div></div><div style="display:flex;gap:8px;align-items:center"><span class="src d365">Dynamics 365</span><span class="pill p-red">High</span></div></div>
          <div class="li"><div class="lead"><div class="rowicon">&#8635;</div><div><div class="t">Renewal window, 20 days</div><div class="m">Sample Account Lima · End 2 Dec 2026 · Reminder not due at this window</div></div></div><div style="display:flex;gap:8px;align-items:center"><span class="src d365">Dynamics 365</span><span class="pill p-red">High</span></div></div>
          <div class="li"><div class="lead"><div class="rowicon">&#8635;</div><div><div class="t">Renewal window, 55 days</div><div class="m">Sample Account Mike · End 6 Jan 2027</div></div></div><div style="display:flex;gap:8px;align-items:center"><span class="src d365">Dynamics 365</span><span class="pill p-amber">Medium</span></div></div>
          <div class="li"><div class="lead"><div class="rowicon">&#9650;</div><div><div class="t">No recent activity</div><div class="m">Sample Opportunity Alpha 3 · 26 days since last activity</div></div></div><div style="display:flex;gap:8px;align-items:center"><span class="src d365">Dynamics 365</span><span class="pill p-amber">Medium</span></div></div>
          <div class="li"><div class="lead"><div class="rowicon">&#9650;</div><div><div class="t">Missing next action</div><div class="m">Sample Opportunity Lima 2 · Next action due 18 Nov 2026</div></div></div><div style="display:flex;gap:8px;align-items:center"><span class="src d365">Dynamics 365</span><span class="pill p-green">Low</span></div></div>
          <div class="li"><div class="lead"><div class="rowicon">&#9819;</div><div><div class="t">Account plan action due</div><div class="m">Sample Account Alpha · Due in 5 days</div></div></div><div style="display:flex;gap:8px;align-items:center"><span class="src d365">Dynamics 365</span><span class="pill p-green">Low</span></div></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9881;</div><div><h2>Reminders (9)</h2><div class="sub">Choose what you want to be notified about</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Followed customers</span><span class="sw"></span></div>
          <div class="kv-row"><span>Followed opportunities</span><span class="sw"></span></div>
          <div class="kv-row"><span>Contract and renewal reminders</span><span class="sw"></span></div>
          <div class="kv-row"><span>Meeting reminders</span><span class="sw"></span></div>
          <div class="kv-row"><span>Pipeline reminders</span><span class="sw"></span></div>
          <div class="kv-row"><span>Account-plan reminders</span><span class="sw"></span></div>
          <div class="kv-row"><span>Severity threshold</span><span class="sel">Medium and above</span></div>
          <div class="kv-row"><span>Snooze duration</span><span class="sel">1 day</span></div>
          <div class="kv-row"><span>Duplicate suppression</span><span class="sw"></span></div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9993;</div><div><h2>Email and Teams summaries (8)</h2><div class="sub">Set up your personalised digest</div></div></div>
        <div class="body">
          <div class="kv-row"><span><span class="src outlook">Email</span></span><span class="sw"></span></div>
          <div class="kv-row"><span><span class="src teams">Teams</span></span><span class="sw"></span></div>
          <div class="kv-row"><span><span class="src news">In-app (Copilot)</span></span><span class="sw"></span></div>
          <div class="kv-row"><span>Delivery time</span><span class="sel">08:00 (local time)</span></div>
          <div class="kv-row"><span>Working days</span><span class="sel">Monday to Friday</span></div>
          <div class="kv-row"><span>Quiet hours</span><span class="sel">19:00 to 07:00</span></div>
          <div class="kv-row"><span>Summary scope</span><span class="sel">My customers and deals</span></div>
          <div class="kv-row"><span>Time zone</span><span class="sel">Europe/Dublin</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Daily summary preview (5)</h2><div class="sub">Example of what you receive each morning (sample)</div></div></div>
        <div class="body">
          <div class="kv-row"><span><span class="pill p-red">1</span> meeting to prepare</span><span class="meta">Sample Account Alpha</span></div>
          <div class="kv-row"><span><span class="pill p-amber">2</span> opportunities need attention</span><span class="meta">Bravo, Lima 2</span></div>
          <div class="kv-row"><span><span class="pill p-amber">2</span> contracts in renewal window</span><span class="meta">Lima 20 days, Mike 55 days</span></div>
          <div class="kv-row"><span><span class="pill p-grey">2</span> relevant account news items</span><span class="meta">Lima, Mike</span></div>
          <div class="kv-row"><span><span class="pill p-red">1</span> critical control alert</span><span class="meta">DPIA not signed</span></div>
          <div class="grow"></div>
          <div class="lock">Critical control alerts are never suppressed by the daily cap, quiet hours or snooze.</div>
        </div>
      </section>
    </div>
'@
Build-Page -file 'notifications.html' -title 'Notifications (wireframe)' -active 'notifications' -h1 'Notifications' -sub "Manage today's actions, reminders and scheduled summaries." -cta '<a class="btn" href="#">Save preferences</a>' -body $notifBody

# ---------- MEETINGS ----------
$meetBody = @'
    <section class="panel" style="margin-bottom:12px">
      <div class="filters" style="align-items:center;margin-bottom:0">
        <div class="seg"><span class="on">Today</span><span>This week</span></div>
        <div class="sel" style="flex:1;min-width:320px">Select meeting: 10:00 · Sample Account Alpha · Discovery call · Ready</div>
        <div class="meta">Preparation is generated only for the selected meeting.</div>
      </div>
    </section>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9787;</div><div><h2>Contact brief (5)</h2><div class="sub">Sample Account Alpha</div></div></div>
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
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Customer and opportunity position (6)</h2><div class="sub">Dynamics 365</div></div></div>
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
        <div class="phead"><div class="badge">&#9733;</div><div><h2>Account signals (5)</h2><div class="sub">Sample news and signals with source and date</div></div><a class="more" href="accounts.html">View all &rsaquo;</a></div>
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
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9632;</div><div><h2>Sirion and Kantata (5)</h2><div class="sub">Test entries. Pending field mapping</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Sirion contract</span><span>SAMPLE-CT-001</span></div>
          <div class="kv-row"><span>Term</span><span>1 Jan 2026 to 27 Nov 2026</span></div>
          <div class="kv-row"><span>Sirion status</span><span class="pill p-amber">Pending mapping</span></div>
          <div class="kv-row"><span>Kantata delivery</span><span class="pill p-amber">Pending mapping</span></div>
          <div class="kv-row"><span>Next milestone</span><span>To be confirmed (step 5.1)</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9998;</div><div><h2>Sales Navigator and market (5)</h2><div class="sub">Pending DPIA for contact data. Market sources to confirm</div></div></div>
        <div class="body">
          <div class="kv-row"><span>LinkedIn: Test contact A</span><span class="pill p-amber">Pending DPIA</span></div>
          <div class="kv-row"><span>LinkedIn: Test contact B</span><span class="pill p-amber">Pending DPIA</span></div>
          <div class="kv-row"><span>Market news items linked</span><span>2 (sample)</span></div>
          <div class="kv-row"><span>Approved source</span><span class="pill p-amber">To confirm</span></div>
          <div class="kv-row"><span>Last refresh</span><span>12 Nov 2026, 07:00</span></div>
        </div>
      </section>
    </div>
    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>From insight to action (5)</h2><div class="sub">Five parts of the brief. AI-generated steps are for seller review</div></div><a class="btn sm" href="#" style="margin-left:auto">Create action</a></div>
        <div class="body">
          <div class="flow"><div class="ico">&#9679;</div><div class="strong">Signal</div><div class="meta">Sample news: data platform investment (9 Nov 2026, Sample News Source A)</div></div>
          <div class="flow"><div class="ico">&#8595;</div><div class="strong">Customer implication</div><div class="meta">Likely investment in data platform and reporting (hypothesis)</div></div>
          <div class="flow"><div class="ico">&#9650;</div><div class="strong">Relevant Version 1 capability</div><div class="meta">Data and AI advisory, OFF-DATA-01 (sample reference)</div></div>
          <div class="flow"><div class="ico">&#9632;</div><div class="strong">Supporting source</div><div class="meta">Sample News Source A, 9 Nov 2026</div></div>
          <div class="flow"><div class="ico">&#10003;</div><div class="strong">Seller action</div><div class="meta">Confirm the data platform scope with Test contact A before the renewal date</div></div>
        </div>
      </section>
    </div>
'@
Build-Page -file 'meetings.html' -title 'Meetings (wireframe)' -active 'meetings' -h1 'Meetings' -sub 'Select a customer meeting, then generate a focused preparation brief.' -cta '<a class="btn" href="#">Refresh preparation</a>' -body $meetBody

# ---------- PIPELINE ----------
$pipeBody = @'
    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Opportunities requiring attention (8)</h2><div class="sub">Open opportunities that break a rule. Sorted by severity, then close date. Sample dataset, all owners</div></div></div>
        <div class="filters">
          <div class="inp">Search opportunities...</div>
          <div class="sel">All stages</div>
          <div class="sel">All issue types</div>
          <div class="sel">All accounts</div>
        </div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Opportunity</th><th>Account</th><th>Issue</th><th>Severity</th><th>Expected close</th><th>Stage</th><th>Action</th></tr></thead>
          <tbody>
            <tr><td><div class="strong">Sample Opportunity Bravo 1</div><div class="sm-t">EUR 120,000 · OPP-1002 · Test Seller 01</div></td><td>Sample Account Bravo</td><td>Close date at risk</td><td><span class="pill p-red">High</span></td><td>5 Nov 2026</td><td>Qualify</td><td><a class="btn sm out" href="#">Review</a></td></tr>
            <tr><td><div class="strong">Sample Opportunity Delta 1</div><div class="sm-t">EUR 250,000 · OPP-1004 · Test Seller 02</div></td><td>Sample Account Delta</td><td>Missing next action</td><td><span class="pill p-amber">Medium</span></td><td>4 Dec 2026</td><td>Develop Proposal</td><td><a class="btn sm out" href="#">Add action</a></td></tr>
            <tr><td><div class="strong">Sample Opportunity Echo 1</div><div class="sm-t">EUR 410,000 · OPP-1005 · Test Seller 03</div></td><td>Sample Account Echo</td><td>No recent activity</td><td><span class="pill p-amber">Medium</span></td><td>30 Nov 2026</td><td>In Negotiation</td><td><a class="btn sm out" href="#">Add action</a></td></tr>
            <tr><td><div class="strong">Sample Opportunity Golf 1</div><div class="sm-t">EUR 180,000 · OPP-1007 · Test Seller 04</div></td><td>Sample Account Golf</td><td>Close date at risk</td><td><span class="pill p-red">High</span></td><td>10 Nov 2026</td><td>In Negotiation</td><td><a class="btn sm out" href="#">Review</a></td></tr>
            <tr><td><div class="strong">Sample Opportunity Golf 2</div><div class="sm-t">EUR 95,000 · OPP-1008 · Test Seller 04</div></td><td>Sample Account Golf</td><td>Missing next action</td><td><span class="pill p-amber">Medium</span></td><td>11 Dec 2026</td><td>Develop Proposal</td><td><a class="btn sm out" href="#">Add action</a></td></tr>
            <tr><td><div class="strong">Sample Opportunity India 1</div><div class="sm-t">EUR 310,000 · OPP-1009 · Test Seller 05</div></td><td>Sample Account Hotel</td><td>No recent activity</td><td><span class="pill p-amber">Medium</span></td><td>8 Dec 2026</td><td>In Negotiation</td><td><a class="btn sm out" href="#">Add action</a></td></tr>
            <tr><td><div class="strong">Sample Opportunity Juliet 1</div><div class="sm-t">EUR 75,000 · OPP-1011 · Test Seller 06</div></td><td>Sample Account Juliet</td><td>Close date at risk</td><td><span class="pill p-red">High</span></td><td>30 Oct 2026</td><td>Discover</td><td><a class="btn sm out" href="#">Review</a></td></tr>
            <tr><td><div class="strong">Sample Opportunity Juliet 2</div><div class="sm-t">EUR 150,000 · OPP-1012 · Test Seller 06</div></td><td>Sample Account Kilo</td><td>Missing next action</td><td><span class="pill p-amber">Medium</span></td><td>20 Dec 2026</td><td>Develop Proposal</td><td><a class="btn sm out" href="#">Add action</a></td></tr>
          </tbody>
        </table>
        </div>
        <div class="pager"><span>Showing 1 to 8 of 8 opportunities</span><span><span class="pg on">1</span></span></div>
      </section>
    </div>
    <div class="row c3">
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Deal-health insights (5)</h2><div class="sub">Key themes across the pipeline</div></div></div>
        <div class="body">
          <div class="ins"><span class="num" style="background:var(--red-bg);color:var(--red)">3</span><span class="t">Opportunities with stale close dates</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--amber-bg);color:var(--amber)">3</span><span class="t">Missing next actions</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--amber-bg);color:var(--amber)">2</span><span class="t">No recent activity</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--blue-bg);color:var(--blue)">0</span><span class="t">Approvals delayed (rule not in sample)</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--grey-bg);color:var(--grey)">3</span><span class="t">Opportunities in Discover or Qualify over 30 days</span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9888;</div><div><h2>Common risk themes (5)</h2><div class="sub">Top themes from open exceptions</div></div></div>
        <div class="body">
          <div class="ins"><span class="num" style="background:var(--red-bg);color:var(--red)">3</span><span class="t">Close dates in the past</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--amber-bg);color:var(--amber)">3</span><span class="t">Next actions overdue</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--amber-bg);color:var(--amber)">2</span><span class="t">Customer contact gap over 21 days</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--grey-bg);color:var(--grey)">2</span><span class="t">Owners with two or more exceptions</span><span class="chev">&rsaquo;</span></div>
          <div class="ins"><span class="num" style="background:var(--grey-bg);color:var(--grey)">1</span><span class="t">Single-threaded deals (sample)</span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10003;</div><div><h2>Recommended actions (5)</h2><div class="sub">Actions to improve pipeline health</div></div></div>
        <div class="body">
          <div class="step"><span class="chk"></span><span>Update next actions on overdue opportunities</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Reconfirm close dates in the past with the buyer</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Log customer contact on stalled negotiations</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Validate forecast categories before month end</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Assign a second contact to single-threaded deals</span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
    </div>
    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#8635;</div><div><h2>Recent material movements (5)</h2><div class="sub">Last 14 days (29 Oct to 12 Nov 2026). From audit history, sample</div></div><span class="spacer"></span><span class="sel">Last 14 days</span></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Date</th><th>Opportunity</th><th>Account</th><th>Change</th><th>Previous to new</th><th>Source</th></tr></thead>
          <tbody>
            <tr><td>9 Nov 2026</td><td>Sample Opportunity Alpha 1</td><td>Sample Account Alpha</td><td>Estimated TCV</td><td>EUR 80,000 to 85,000</td><td><span class="src d365">Dynamics 365</span></td></tr>
            <tr><td>6 Nov 2026</td><td>Sample Opportunity Echo 1</td><td>Sample Account Echo</td><td>Close date moved</td><td>20 Nov to 30 Nov 2026</td><td><span class="src d365">Dynamics 365</span></td></tr>
            <tr><td>4 Nov 2026</td><td>Sample Opportunity Delta 1</td><td>Sample Account Delta</td><td>Next action moved</td><td>6 Nov to 9 Nov 2026</td><td><span class="src d365">Dynamics 365</span></td></tr>
            <tr><td>2 Nov 2026</td><td>Sample Opportunity Delta 1</td><td>Sample Account Delta</td><td>Stage changed</td><td>Qualify to Develop Proposal</td><td><span class="src d365">Dynamics 365</span></td></tr>
            <tr><td>30 Oct 2026</td><td>Sample Opportunity Bravo 1</td><td>Sample Account Bravo</td><td>Close date moved</td><td>28 Oct to 5 Nov 2026</td><td><span class="src d365">Dynamics 365</span></td></tr>
          </tbody>
        </table>
        </div>
        <div class="note">Excluded: a change on 25 Oct 2026 for Sample Opportunity Charlie 1, outside the 14-day window.</div>
      </section>
    </div>
'@
Build-Page -file 'pipeline.html' -title 'Pipeline (wireframe)' -active 'pipeline' -h1 'Pipeline and Deal Health' -sub 'Focus on opportunities requiring judgement, evidence or action. Sample dataset, all owners.' -cta '<a class="btn" href="#">View full pipeline &rarr;</a>' -body $pipeBody

# ---------- RENEWALS (all owners, 90-day window) ----------
$renBody = @'
    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#9998;</div><div><h2>Contracts and SOWs (11)</h2><div class="sub">Renewals within 90 days. Bands from contract end date. Sample dataset, all owners</div></div><a class="more" href="#">View all contracts &rsaquo;</a></div>
        <div class="filters">
          <div class="inp">Search by customer, contract or owner...</div>
          <div class="sel">Renewal window: All</div>
          <div class="sel">Owner: All</div>
        </div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Customer</th><th>Contract</th><th>End date</th><th>Renewal window</th><th>Owner</th><th>Sources</th><th>Action</th></tr></thead>
          <tbody>
            <tr><td class="strong">Sample Account Alpha</td><td>Managed services agreement</td><td>27 Nov 2026</td><td><span class="pill p-red">15 days</span></td><td>Test Seller 01</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Contact customer</a></td></tr>
            <tr><td class="strong">Sample Account Lima</td><td>Fleet services SOW</td><td>2 Dec 2026</td><td><span class="pill p-red">20 days</span></td><td>Test Seller 01</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Contact customer</a></td></tr>
            <tr><td class="strong">Sample Account Juliet</td><td>Interim services</td><td>3 Dec 2026</td><td><span class="pill p-red">21 days</span></td><td>Test Seller 06</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Contact customer</a></td></tr>
            <tr><td class="strong">Sample Account Echo</td><td>Solution services</td><td>12 Dec 2026</td><td><span class="pill p-red">30 days</span></td><td>Test Seller 03</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Create opportunity</a></td></tr>
            <tr><td class="strong">Sample Account Bravo</td><td>Application support</td><td>27 Dec 2026</td><td><span class="pill p-amber">45 days</span></td><td>Test Seller 01</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Review terms</a></td></tr>
            <tr><td class="strong">Sample Account Mike</td><td>Product review licence</td><td>6 Jan 2027</td><td><span class="pill p-amber">55 days</span></td><td>Test Seller 01</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Prepare renewal</a></td></tr>
            <tr><td class="strong">Sample Account Foxtrot</td><td>Data platform services</td><td>11 Jan 2027</td><td><span class="pill p-amber">60 days</span></td><td>Test Seller 03</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Monitor</a></td></tr>
            <tr><td class="strong">Sample Account November</td><td>Regional expansion SOW</td><td>21 Jan 2027</td><td><span class="pill p-green">70 days</span></td><td>Test Seller 01</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Monitor</a></td></tr>
            <tr><td class="strong">Sample Account Charlie</td><td>Business analysis SOW</td><td>26 Jan 2027</td><td><span class="pill p-green">75 days</span></td><td>Test Seller 02</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Prepare renewal</a></td></tr>
            <tr><td class="strong">Sample Account Kilo</td><td>Security services</td><td>2 Feb 2027</td><td><span class="pill p-green">82 days</span></td><td>Test Seller 06</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Monitor</a></td></tr>
            <tr><td class="strong">Sample Account Golf</td><td>Cloud platform SOW</td><td>10 Feb 2027</td><td><span class="pill p-green">90 days</span></td><td>Test Seller 04</td><td><span class="src sirion">Sirion</span> <span class="src kantata">Kantata</span> <span class="src d365">D365</span></td><td><a class="btn sm out" href="#">Monitor</a></td></tr>
          </tbody>
        </table>
        </div>
        <div class="pager"><span>Showing 1 to 11 of 11 contracts in the 90-day window</span><span><span class="pg on">1</span></span></div>
        <div class="note">Not listed: Sample Account Delta (120 days), Sample Account Hotel (183 days), Sample Account India (no end date).</div>
      </section>
    </div>
    <div class="row c3">
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Delivery position (5)</h2><div class="sub">From Kantata (pending mapping)</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Active projects</span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span>Recognised revenue</span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span>Delivery risks</span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span>Delivery health</span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span>Next milestone</span><span>To be confirmed (step 5.1)</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Existing opportunity (5)</h2><div class="sub">From Dynamics 365, for Sample Account Echo</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Related opportunity</span><span>Sample Opportunity Echo 1</span></div>
          <div class="kv-row"><span>Stage</span><span>In Negotiation</span></div>
          <div class="kv-row"><span>Estimated close</span><span>30 Nov 2026</span></div>
          <div class="kv-row"><span>Owner</span><span>Test Seller 03</span></div>
          <div class="kv-row"><span>Forecast category</span><span>Best case</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9819;</div><div><h2>Customer engagement (5)</h2><div class="sub">Sample Account Alpha</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Last meeting</span><span>10 Nov 2026</span></div>
          <div class="kv-row"><span>Next action</span><span>Prepare renewal proposal</span></div>
          <div class="kv-row"><span>Relationship health</span><span class="pill p-green">Strong</span></div>
          <div class="kv-row"><span>Plan status</span><span>Draft</span></div>
          <div class="kv-row"><span>Open actions</span><span>3</span></div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9632;</div><div><h2>Renewal window distribution (11)</h2><div class="sub">Contracts within 90 days, by band (count)</div></div></div>
        <div class="body">
          <div class="bars">
            <div class="b"><div style="height:36%;background:var(--red)"></div></div>
            <div class="b"><div style="height:27%;background:var(--amber)"></div></div>
            <div class="b"><div style="height:36%;background:var(--green)"></div></div>
          </div>
          <div class="bars-x"><span>30 days or less: 4</span><span>31 to 60 days: 3</span><span>61 to 90 days: 4</span></div>
          <div class="legend"><span><i style="background:var(--red)"></i>30 days or less</span><span><i style="background:var(--amber)"></i>31 to 60 days</span><span><i style="background:var(--green)"></i>61 to 90 days</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#8635;</div><div><h2>Source freshness (5)</h2><div class="sub">Last successful sync from each source</div></div></div>
        <div class="body">
          <div class="kv-row"><span><span class="src sirion">Sirion (contracts)</span></span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span><span class="src kantata">Kantata (projects)</span></span><span class="pill p-amber">Not connected</span></div>
          <div class="kv-row"><span><span class="src d365">Dynamics 365 (CRM)</span></span><span>12 Nov 2026, 06:30</span></div>
          <div class="kv-row"><span><span class="src outlook">Outlook calendar</span></span><span>12 Nov 2026, 07:00</span></div>
          <div class="kv-row"><span><span class="src news">Approved news</span></span><span class="pill p-amber">Source to confirm</span></div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9888;</div><div><h2>Data exceptions (5)</h2><div class="sub">Items to correct before reporting</div></div></div>
        <div class="body">
          <div class="kv-row"><span>Missing contract owner</span><span class="pill p-red">1</span></div>
          <div class="kv-row"><span>End date not confirmed in Sirion</span><span class="pill p-amber">11</span></div>
          <div class="kv-row"><span>Contract with no end date</span><span class="pill p-grey">1</span></div>
          <div class="kv-row"><span>Owner not active in Dynamics 365</span><span class="pill p-grey">0</span></div>
          <div class="kv-row"><span>Duplicate contract reference</span><span class="pill p-grey">0</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10003;</div><div><h2>Suggested actions (5)</h2><div class="sub">Confirm before acting</div></div></div>
        <div class="body">
          <div class="step"><span class="chk"></span><span>Engage customer on renewal approach (Lima, Alpha)</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Confirm pricing and commercial terms (Echo)</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Create renewal opportunity in CRM (Bravo)</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Schedule renewal call for Mike (55 days)</span><span class="chev">&rsaquo;</span></div>
          <div class="step"><span class="chk"></span><span>Review November SOW start terms (70 days)</span><span class="chev">&rsaquo;</span></div>
        </div>
      </section>
    </div>
'@
Build-Page -file 'renewals.html' -title 'Renewals (wireframe)' -active 'renewals' -h1 'Contract and Renewal Intelligence' -sub 'Contract and SOW events in the next 90 days requiring commercial action. Sample dataset, all owners.' -cta '<a class="btn" href="#">+ Create renewal action</a>' -body $renBody

# ---------- ACCOUNTS (Sample Account Alpha) ----------
$accBody = @'
    <div class="banner">
      <div><div class="v" style="font-size:18px">Sample Account Alpha</div><div class="meta">Sample sector · Strategic account</div></div>
      <div><div class="k">Relationship health</div><div class="v"><span class="pill p-green">Strong</span></div></div>
      <div><div class="k">Account owner</div><div class="v">Test Seller 01<small>Sales</small></div></div>
      <div><div class="k">Plan status</div><div class="v"><span class="pill p-blue p-plain">Draft</span><small>Last updated 10 Nov 2026</small></div></div>
      <div><div class="k">Next review due</div><div class="v">15 Dec 2026</div></div>
    </div>
    <div class="row c3">
      <section class="panel">
        <div class="phead"><div class="badge">&#9776;</div><div><h2>Current services (5)</h2><div class="sub">Live delivery (sample)</div></div><a class="more" href="#">View all</a></div>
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
        <div class="phead"><div class="badge">&#9819;</div><div><h2>Key stakeholders (5)</h2><div class="sub">Roles only. No inferred ratings</div></div><a class="more" href="#">View all</a></div>
        <div class="body">
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TA</div><div><div class="t">Test contact A</div><div class="m">Sponsor (sample)</div></div></div><span class="pill p-blue">Sponsor</span></div>
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TB</div><div><div class="t">Test contact B</div><div class="m">Technical lead (sample)</div></div></div><span class="pill p-blue">Technical</span></div>
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TC</div><div><div class="t">Test contact C</div><div class="m">Procurement (sample)</div></div></div><span class="pill p-grey">Procurement</span></div>
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TD</div><div><div class="t">Test contact D</div><div class="m">Finance (sample)</div></div></div><span class="pill p-grey">Finance</span></div>
          <div class="li"><div class="lead"><div class="avatar" style="width:30px;height:30px;font-size:11px">TE</div><div><div class="t">Test contact E</div><div class="m">Operations (sample)</div></div></div><span class="pill p-grey">Operations</span></div>
        </div>
      </section>
    </div>
    <div class="row c3">
      <section class="panel">
        <div class="phead"><div class="badge">&#9632;</div><div><h2>Contracts and SOWs (5)</h2><div class="sub">Sirion end dates. Test entries</div></div><a class="more" href="renewals.html">View all</a></div>
        <div class="body">
          <div class="li"><div><div class="t">Managed services agreement</div><div class="m">End 27 Nov 2026</div></div><span class="pill p-red">15 days</span></div>
          <div class="li"><div><div class="t">Data platform SOW (sample)</div><div class="m">End 30 Jun 2027</div></div><span class="pill p-grey">230 days</span></div>
          <div class="li"><div><div class="t">Reporting SOW (sample)</div><div class="m">End 30 Sep 2027</div></div><span class="pill p-grey">322 days</span></div>
          <div class="li"><div><div class="t">Training SOW (sample)</div><div class="m">End 31 Mar 2028</div></div><span class="pill p-grey">505 days</span></div>
          <div class="li"><div><div class="t">Licence agreement (sample)</div><div class="m">End 31 Dec 2028</div></div><span class="pill p-grey">780 days</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9733;</div><div><h2>Customer and market signals (5)</h2><div class="sub">Approved sources only</div></div><a class="more" href="#">View all</a></div>
        <div class="body">
          <div class="li"><div class="lead"><div><div class="t">Sample news: data platform investment</div><div class="m">Sample News Source A · 9 Nov 2026</div></div></div><span class="pill p-blue">News</span></div>
          <div class="li"><div class="lead"><div><div class="t">Reporting automation interest</div><div class="m">Signal from contract notes · 11 Nov 2026</div></div></div><span class="pill p-grey">Signal</span></div>
          <div class="li"><div class="lead"><div><div class="t">New data lead appointed</div><div class="m">Potential sponsor (sample)</div></div></div><span class="pill p-grey">LinkedIn</span></div>
          <div class="li"><div class="lead"><div><div class="t">Budget cycle opens Q1 2027</div><div class="m">Account plan note · 10 Nov 2026</div></div></div><span class="pill p-grey">Signal</span></div>
          <div class="li"><div class="lead"><div><div class="t">Renewal conversation started</div><div class="m">Outlook thread · 3 Nov 2026</div></div></div><span class="pill p-blue">Outlook</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9819;</div><div><h2>Strategic initiatives (5)</h2><div class="sub">From the account plan</div></div><a class="more" href="#">View all</a></div>
        <div class="body">
          <div class="li"><div><div class="t">Data platform modernisation</div><div class="m">Sample initiative</div></div><span class="pill p-blue">In planning</span></div>
          <div class="li"><div><div class="t">Reporting automation</div><div class="m">Sample initiative</div></div><span class="pill p-green">Active</span></div>
          <div class="li"><div><div class="t">Managed support expansion</div><div class="m">Sample initiative</div></div><span class="pill p-blue">In planning</span></div>
          <div class="li"><div><div class="t">Training rollout</div><div class="m">Sample initiative</div></div><span class="pill p-green">Active</span></div>
          <div class="li"><div><div class="t">Cloud landing zone review</div><div class="m">Sample initiative</div></div><span class="pill p-grey">Paused</span></div>
        </div>
      </section>
    </div>
    <div class="row c3">
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Whitespace themes (5)</h2><div class="sub">AI-generated, for human review</div></div><a class="more" href="#">View all</a></div>
        <div class="body">
          <div class="li"><div><div class="t">Data and AI advisory</div><div class="m">Suggested OFF-DATA-01 (sample)</div></div><span class="pill p-blue">AI generated</span></div>
          <div class="li"><div><div class="t">Additional managed services</div><div class="m">Suggested OFF-PROC-03 (sample)</div></div><span class="pill p-blue">AI generated</span></div>
          <div class="li"><div><div class="t">Cloud security services</div><div class="m">Suggested OFF-CLOUD-02 (sample)</div></div><span class="pill p-blue">AI generated</span></div>
          <div class="li"><div><div class="t">Training and enablement</div><div class="m">Suggested OFF-PROC-03 (sample)</div></div><span class="pill p-blue">AI generated</span></div>
          <div class="li"><div><div class="t">Industry solutions</div><div class="m">Suggested OFF-DATA-01 (sample)</div></div><span class="pill p-blue">AI generated</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9888;</div><div><h2>Risks and considerations (5)</h2><div class="sub">Sample risks</div></div><a class="more" href="#">View all</a></div>
        <div class="body">
          <div class="li"><div><div class="t">Budget approval not yet scheduled</div><div class="m">Sample risk</div></div><span class="pill p-orange">High</span></div>
          <div class="li"><div><div class="t">Decision timeline uncertain</div><div class="m">Sample risk</div></div><span class="pill p-amber">Medium</span></div>
          <div class="li"><div><div class="t">Resource constraints</div><div class="m">Sample risk</div></div><span class="pill p-green">Low</span></div>
          <div class="li"><div><div class="t">Competing supplier in data platform</div><div class="m">Sample risk</div></div><span class="pill p-amber">Medium</span></div>
          <div class="li"><div><div class="t">Dependency on third-party integration</div><div class="m">Sample risk</div></div><span class="pill p-green">Low</span></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#10003;</div><div><h2>Next actions (5)</h2><div class="sub">Dated, owned by you</div></div><a class="more" href="#">View all</a></div>
        <div class="body">
          <div class="kv-row"><span>Confirm renewal approach with Test contact A</span><span class="strong">20 Nov</span></div>
          <div class="kv-row"><span>Review data platform scope before renewal</span><span class="strong">1 Dec</span></div>
          <div class="kv-row"><span>Update account plan with latest signals</span><span class="strong">10 Dec</span></div>
          <div class="kv-row"><span>Prepare executive briefing for Test contact B</span><span class="strong">15 Dec</span></div>
          <div class="kv-row"><span>Share reporting case study</span><span class="strong">18 Dec</span></div>
        </div>
      </section>
    </div>
'@
Build-Page -file 'accounts.html' -title 'Accounts (wireframe)' -active 'accounts' -h1 'Account Intelligence / Account Plan' -sub 'Understand your account, identify opportunities and drive growth.' -cta '<a class="btn" href="#">Update account plan</a>' -body $accBody -searchText 'Ask Copilot a question about this account...'

# ---------- TEAM ACTIVITY (Manager view) ----------
$teamBody = @'
    <div class="row c1">
      <section class="panel">
        <div class="kpi">
          <div><div class="n">6</div><div class="l">Customer meetings, next 7 days (matched)</div></div>
          <div><div class="n">3</div><div class="l">Contracts at risk (30 days or less)</div></div>
          <div><div class="n">9</div><div class="l">Renewals in the 90-day window</div></div>
          <div><div class="n">EUR 1.06M</div><div class="l">Open value with a pipeline exception</div></div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9638;</div><div><h2>Customer meetings booked (6)</h2><div class="sub">Next 7 days: customer, topic and owner</div></div></div>
        <div class="body">
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov, 10:00</div><div><div class="t">Sample Account Alpha · Discovery call</div><div class="m">Test Seller 01</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov, 12:00</div><div><div class="t">Sample Account Lima · Renewal call</div><div class="m">Test Seller 01</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov, 15:00</div><div><div class="t">Sample Account Mike · Product review</div><div class="m">Test Seller 01</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Fri 13 Nov, 11:00</div><div><div class="t">Sample Account Charlie · Renewal options</div><div class="m">Test Seller 02</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Mon 16 Nov, 10:00</div><div><div class="t">Sample Account Echo · Solution workshop</div><div class="m">Test Seller 03</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="li"><div class="lead"><div class="time">Tue 17 Nov, 15:00</div><div><div class="t">Sample Account Golf · Account review</div><div class="m">Test Seller 04</div></div></div><span class="pill p-green">Matched</span></div>
          <div class="grow"></div>
          <div class="note">Not counted: one unmatched prospect call (Test Seller 01, 13 Nov). No CRM match.</div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9888;</div><div><h2>Contracts ending within 60 days (6)</h2><div class="sub">Team contracts. Red 30 days or less, amber 31 to 60</div></div></div>
        <div class="body">
          <div class="li"><div class="lead"><div><div class="t">Sample Account Alpha</div><div class="m">Test Seller 01 · End 27 Nov 2026 · No open exception</div></div></div><span class="pill p-red">15 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Lima</div><div class="m">Test Seller 01 · End 2 Dec 2026 · No open exception</div></div></div><span class="pill p-red">20 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Echo</div><div class="m">Test Seller 03 · End 12 Dec 2026 · Open exception on OPP-1005</div></div></div><span class="pill p-red">30 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Bravo</div><div class="m">Test Seller 01 · End 27 Dec 2026 · Open exception on OPP-1002</div></div></div><span class="pill p-amber">45 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Mike</div><div class="m">Test Seller 01 · End 6 Jan 2027 · No open exception</div></div></div><span class="pill p-amber">55 days</span></div>
          <div class="li"><div class="lead"><div><div class="t">Sample Account Foxtrot</div><div class="m">Test Seller 03 · End 11 Jan 2027 · No open exception</div></div></div><span class="pill p-amber">60 days</span></div>
          <div class="grow"></div>
          <div class="note">Sample Account Juliet (21 days, Test Seller 06) is outside this manager's team.</div>
        </div>
      </section>
    </div>
    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#9819;</div><div><h2>Team members (6)</h2><div class="sub">Open pipeline, exceptions, meetings, renewals and field changes, per seller</div></div></div>
        <div class="scroll">
        <table class="tbl">
          <thead><tr><th>Seller</th><th>Team</th><th>Open opportunities</th><th>Exceptions</th><th>Meetings, next 7 days</th><th>Renewals, 90 days</th><th>Field changes, 14 days</th></tr></thead>
          <tbody>
            <tr><td class="strong">Test Seller 01</td><td>Manager 01</td><td>10</td><td><span class="pill p-red">1</span></td><td>3</td><td>5</td><td>2</td></tr>
            <tr><td class="strong">Test Seller 02</td><td>Manager 01</td><td>2</td><td><span class="pill p-amber">1</span></td><td>1</td><td>1</td><td>2</td></tr>
            <tr><td class="strong">Test Seller 03</td><td>Manager 01</td><td>1</td><td><span class="pill p-amber">1</span></td><td>1</td><td>2</td><td>1</td></tr>
            <tr><td class="strong">Test Seller 04</td><td>Manager 01</td><td>2</td><td><span class="pill p-red">2</span></td><td>1</td><td>1</td><td>0</td></tr>
            <tr><td class="strong">Test Seller 05</td><td>Other team</td><td>2</td><td><span class="pill p-amber">1</span></td><td>0</td><td>0</td><td>0</td></tr>
            <tr><td class="strong">Test Seller 06</td><td>Other team</td><td>3</td><td><span class="pill p-red">2</span></td><td>0</td><td>2</td><td>0</td></tr>
          </tbody>
        </table>
        </div>
        <div class="note">Manager view shows SELL-01 to SELL-04. CCO, DCO and Admin see all six sellers. Team membership is a test assumption until AR-01 is confirmed.</div>
      </section>
    </div>
    <div class="row c1">
      <section class="panel">
        <div class="phead"><div class="badge">&#10022;</div><div><h2>Insights (5)</h2><div class="sub">Generated from pipeline, exceptions and audit history. Review before acting</div></div></div>
        <div class="body">
          <div class="ins"><span class="num" style="background:var(--red-bg);color:var(--red)">!</span><span class="t"><strong>EUR 1.06M of open value has an exception</strong><div class="meta">Across four sellers: OPP-1002, 1004, 1005, 1007 and 1008</div></span><span class="pill p-red">Act this week</span></div>
          <div class="ins"><span class="num" style="background:var(--red-bg);color:var(--red)">3</span><span class="t"><strong>Three contracts end within 30 days</strong><div class="meta">Alpha (15 days), Lima (20 days) and Echo (30 days). Confirm renewal approach</div></span><span class="pill p-red">Act this week</span></div>
          <div class="ins"><span class="num" style="background:var(--amber-bg);color:var(--amber)">2</span><span class="t"><strong>Two of five recent changes moved a close date later</strong><div class="meta">OPP-1002 and OPP-1005. Check forecast before month end</div></span><span class="pill p-amber">Watch</span></div>
          <div class="ins"><span class="num" style="background:var(--amber-bg);color:var(--amber)">1</span><span class="t"><strong>One customer meeting cannot be prepared</strong><div class="meta">Unmatched prospect call for Test Seller 01. Account needs matching in CRM</div></span><span class="pill p-amber">Watch</span></div>
          <div class="ins"><span class="num" style="background:var(--blue-bg);color:var(--blue)">6</span><span class="t"><strong>Six matched customer meetings in the next 7 days</strong><div class="meta">Three for Test Seller 01. Prepare briefs one hour before each start</div></span><span class="pill p-blue">Info</span></div>
        </div>
      </section>
    </div>
'@
Build-Page -file 'team.html' -title 'Team activity (wireframe)' -active 'team' -h1 'Team Activity' -sub "Monitor customer meetings, contracts at risk, renewals and pipeline activity for your team." -cta '<span class="seg"><span class="on">Manager: my team</span><span>All sellers</span></span>' -body $teamBody -userName 'Test Manager 01' -userRole 'Manager' -initials 'TM' -searchText "Ask Copilot about your team's pipeline, renewals or meetings..."

# ---------- SETTINGS ----------
$setBody = @'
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
            <div>CCO, DCO, Admin</div><div>All records. Team activity section</div>
          </div>
          <div class="grow"></div>
          <div class="lock">Integrations return only records the signed-in user can access, including for the Meeting Brief agent.</div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9993;</div><div><h2>Outlook</h2><div class="sub">Calendar and mail context</div></div><span class="spacer"></span><span class="pill p-green">Connected</span></div>
        <div class="body">
          <div class="kv-row"><span>Scope</span><span>Your calendar and mail context only</span></div>
          <div class="kv-row"><span>Last sync</span><span>12 Nov 2026, 07:00</span></div>
          <div class="grow"></div>
          <div style="margin-top:12px"><a class="btn sm out" href="#">Manage</a></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9993;</div><div><h2>Microsoft Teams</h2><div class="sub">Chats, channels and alerts</div></div><span class="spacer"></span><span class="pill p-green">Connected</span></div>
        <div class="body">
          <div class="kv-row"><span>Scope</span><span>Your own chats and channels</span></div>
          <div class="kv-row"><span>Alerts</span><span>Post to your own chat only</span></div>
          <div class="kv-row"><span>Last sync</span><span>12 Nov 2026, 07:00</span></div>
          <div style="margin-top:12px"><a class="btn sm out" href="#">Manage</a></div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9650;</div><div><h2>Dynamics 365 Sales</h2><div class="sub">Accounts, opportunities and contacts</div></div><span class="spacer"></span><span class="pill p-green">Connected</span></div>
        <div class="body">
          <div class="kv-row"><span>Accounts</span><span>Where you are the Account Owner</span></div>
          <div class="kv-row"><span>Opportunities</span><span>Where you are the Opportunity Owner (Responsible)</span></div>
          <div class="kv-row"><span>Contacts</span><span>Linked to those accounts</span></div>
          <div style="margin-top:12px"><a class="btn sm out" href="#">Manage</a></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#8635;</div><div><h2>Sirion</h2><div class="sub">Contract truth</div></div><span class="spacer"></span><span class="pill p-amber">Pending mapping</span></div>
        <div class="body">
          <div class="kv-row"><span>Scope</span><span>Contracts for accounts you own in Dynamics 365</span></div>
          <div class="kv-row"><span>Status</span><span>Field mapping to be confirmed (step 5.1)</span></div>
          <div style="margin-top:12px"><button class="btn sm" disabled>Awaiting step 5.1</button></div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9881;</div><div><h2>Kantata</h2><div class="sub">Delivery, revenue and backlog</div></div><span class="spacer"></span><span class="pill p-amber">Pending mapping</span></div>
        <div class="body">
          <div class="kv-row"><span>Scope</span><span>Delivery and backlog for accounts you own</span></div>
          <div class="kv-row"><span>Status</span><span>Field mapping to be confirmed (step 5.1)</span></div>
          <div style="margin-top:12px"><button class="btn sm" disabled>Awaiting step 5.1</button></div>
        </div>
      </section>
      <section class="panel">
        <div class="phead"><div class="badge">&#9632;</div><div><h2>LinkedIn Sales Navigator</h2><div class="sub">Contact background, via Dynamics 365</div></div><span class="spacer"></span><span class="pill p-blue">Via Dynamics 365</span></div>
        <div class="body">
          <div class="kv-row"><span>Scope</span><span>Contacts linked to your own accounts</span></div>
          <div class="kv-row"><span>Fields</span><span>Signed specification only (step 3.7)</span></div>
          <div class="kv-row"><span>DPIA</span><span class="pill p-amber">Pending sign-off</span></div>
          <div style="margin-top:12px"><button class="btn sm" disabled>Awaiting DPIA</button></div>
        </div>
      </section>
    </div>
    <div class="row c2">
      <section class="panel">
        <div class="phead"><div class="badge">&#9632;</div><div><h2>Market intelligence</h2><div class="sub">Approved news for your accounts</div></div><span class="spacer"></span><span class="pill p-amber">Source to confirm</span></div>
        <div class="body">
          <div class="kv-row"><span>Scope</span><span>News linked to your own accounts and contacts</span></div>
          <div class="kv-row"><span>Sources</span><span>Approved sources only (Commercial Operations)</span></div>
          <div style="margin-top:12px"><button class="btn sm" disabled>Awaiting source approval</button></div>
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
Build-Page -file 'settings.html' -title 'Settings (wireframe)' -active 'settings' -h1 'Settings' -sub 'Connect your applications. Each connection shows only the records you can access.' -cta '' -body $setBody -searchText 'Search settings...'


