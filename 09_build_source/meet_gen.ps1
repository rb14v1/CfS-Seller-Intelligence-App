$meetings = @(
  @{ id = 'alpha'; time = '10:00'; day = 'Fri 13 Nov'; title = 'Discovery call'; account = 'Sample Account Alpha'; attendees = 'Test contacts A and B'; status = 'Ready'; pill = 'p-green'; prepared = '1'; label = 'Brief ready'; view = 'today'
    contact = @{ name = 'Test contact A'; initials = 'TA'; role = 'Sponsor (Chief Operating Officer)'; rel = 'Strong'; relPill = 'p-green'; remit = 'Manages the data platform budget (sample)'; priorities = @('Data platform review', 'Reporting automation', 'Cost control'); last = 'Discovery call agenda, 10 Nov 2026' }
    position = @{ sector = 'Private Sector'; status = 'Active'; opps = '5 open (EUR 354k), owned by you'; primary = 'Sample Opportunity Alpha 1 · Qualify · close 15 Dec 2026'; other = 'Sample Opportunity Alpha 5 · In Negotiation · EUR 140,000'; lastMeeting = '10 Nov 2026'; plan = 'Draft. Next review 15 Dec 2026' }
    signals = @( @{ t = 'Data platform investment'; m = 'Sample News Source A · 9 Nov 2026'; rel = 'High'; cls = 'p-green' }, @{ t = 'Reporting and automation review'; m = 'Signal from contract notes · 11 Nov 2026'; rel = 'Medium'; cls = 'p-amber' }, @{ t = 'Budget cycle opens Q1 2027'; m = 'Account plan note · 10 Nov 2026'; rel = 'Low'; cls = 'p-grey' } )
    interactions = @( @{ src = 'Outlook'; t = 'RE: Discovery call agenda'; m = 'Let us confirm the data platform scope · 10 Nov' }, @{ src = 'Teams'; t = 'Data platform scope'; m = 'Chat with Test contact A · 9 Nov' } )
    contract = @{ name = 'Managed services agreement (SAMPLE-CT-001)'; end = '27 Nov 2026'; days = '15 days'; band = 'p-red' }
    kantata = 'Active projects 3 · delivery health on track (sample)'
    steps = @( @('Signal', 'Data platform investment (9 Nov 2026, Sample News Source A)'), @('Customer implication', 'Likely investment in data platform and reporting (hypothesis)'), @('Relevant Version 1 capability', 'Data and AI advisory, OFF-DATA-01 (private catalogue)'), @('Supporting source', 'Sample News Source A, 9 Nov 2026'), @('Seller action', 'Confirm the data platform scope with Test contact A before the renewal date') ) }
  @{ id = 'lima'; time = '12:00'; day = 'Fri 13 Nov'; title = 'Renewal call'; account = 'Sample Account Lima'; attendees = 'Lima procurement team'; status = 'Not prepared'; pill = 'p-amber'; prepared = '0'; label = 'Not prepared'; view = 'today'
    contact = @{ name = 'Test contact F'; initials = 'TF'; role = 'Procurement lead (sample)'; rel = 'Stable'; relPill = 'p-blue'; remit = 'Owns the fleet services procurement route'; priorities = @('Renewal scope', 'Fleet telematics', 'Procurement compliance'); last = 'Renewal timing thread, 6 Nov 2026' }
    position = @{ sector = 'UK Public Sector'; status = 'Active'; opps = '2 open (GBP 65k), owned by you'; primary = 'Sample Opportunity Lima 1 · Qualify · GBP 39,000 · close 10 Dec 2026'; other = 'Sample Opportunity Lima 2 · Discover · GBP 26,000'; lastMeeting = '4 Nov 2026'; plan = 'Draft. Next review 11 Dec 2026' }
    signals = @( @{ t = 'Fleet modernisation tender'; m = 'UK public-sector news (sample) · 8 Nov 2026'; rel = 'High'; cls = 'p-green' }, @{ t = 'Procurement framework update'; m = 'Sample news · 4 Nov 2026'; rel = 'Medium'; cls = 'p-amber' }, @{ t = 'New fleet manager'; m = 'Sample news · 2 Nov 2026'; rel = 'Low'; cls = 'p-grey' } )
    interactions = @( @{ src = 'Teams'; t = 'Lima renewal timing'; m = 'Chat with Lima procurement · 6 Nov' }, @{ src = 'Outlook'; t = 'Renewal scope note'; m = 'Scope and pricing questions · 4 Nov' } )
    contract = @{ name = 'Fleet services SOW (test entry)'; end = '2 Dec 2026'; days = '20 days'; band = 'p-red' }
    kantata = 'Not connected. Pending field mapping (step 5.1)'
    steps = @( @('Signal', 'Fleet modernisation tender (8 Nov 2026, UK public-sector news)'), @('Customer implication', 'Renewal scope and route to market need confirming before award'), @('Relevant Version 1 capability', 'Cloud services, OFF-CLOUD-02 (UK public catalogue)'), @('Supporting source', 'UK public-sector news (sample), 8 Nov 2026'), @('Seller action', 'Agree renewal scope and pricing before 2 Dec 2026') ) }
  @{ id = 'unmatched'; time = '14:00'; day = 'Fri 13 Nov'; title = 'Unmatched prospect call'; account = 'No CRM match'; attendees = 'Domain not in CRM'; status = 'No CRM match'; pill = 'p-red'; prepared = '0'; label = 'No CRM match'; view = 'today' }
  @{ id = 'mike'; time = '15:00'; day = 'Fri 13 Nov'; title = 'Product review'; account = 'Sample Account Mike'; attendees = 'Product owner and finance lead'; status = 'Not prepared'; pill = 'p-amber'; prepared = '0'; label = 'Not prepared'; view = 'today'
    contact = @{ name = 'Test contact G'; initials = 'TG'; role = 'Product owner (sample)'; rel = 'Stable'; relPill = 'p-blue'; remit = 'Owns the product review and licence decisions'; priorities = @('Analytics platform', 'Licence consolidation', 'Third-party review'); last = 'Product roadmap update, 3 Nov 2026' }
    position = @{ sector = 'Financial Services'; status = 'Active'; opps = '1 open (EUR 110,000), owned by you'; primary = 'Sample Opportunity Mike 1 · Develop Proposal · close 18 Dec 2026'; other = 'No other open opportunities'; lastMeeting = '5 Nov 2026'; plan = 'Draft. Next review 18 Dec 2026' }
    signals = @( @{ t = 'Analytics hiring'; m = 'Financial services market news (sample) · 10 Nov 2026'; rel = 'High'; cls = 'p-green' }, @{ t = 'Regulatory consultation'; m = 'Sample news · 7 Nov 2026'; rel = 'Medium'; cls = 'p-amber' }, @{ t = 'Product roadmap update'; m = 'Signal from product team · 3 Nov 2026'; rel = 'Low'; cls = 'p-grey' } )
    interactions = @( @{ src = 'Outlook'; t = 'Mike product review invite'; m = 'Calendar invite sent · 5 Nov' }, @{ src = 'Teams'; t = 'Licence timeline'; m = 'Chat with product owner · 2 Nov' } )
    contract = @{ name = 'Product review licence (test entry)'; end = '6 Jan 2027'; days = '55 days'; band = 'p-amber' }
    kantata = 'Not connected. Pending field mapping (step 5.1)'
    steps = @( @('Signal', 'Analytics hiring (10 Nov 2026, financial services news)'), @('Customer implication', 'Analytics platform investment likely before licence renewal'), @('Relevant Version 1 capability', 'Data and AI advisory, OFF-DATA-01 (financial services catalogue)'), @('Supporting source', 'Financial services market news (sample), 10 Nov 2026'), @('Seller action', 'Prepare renewal options before the product review') ) }
  @{ id = 'november'; time = '10:00'; day = 'Mon 16 Nov'; title = 'Kickoff'; account = 'Sample Account November'; attendees = 'Regional lead and programme team'; status = 'Not yet due'; pill = 'p-grey'; prepared = '0'; label = 'Not prepared'; view = 'week'
    contact = @{ name = 'Test contact H'; initials = 'TH'; role = 'Regional lead (sample)'; rel = 'Developing'; relPill = 'p-blue'; remit = 'Leads the regional expansion programme'; priorities = @('Regional rollout', 'Shared services', 'Reporting standard'); last = 'Kickoff agenda draft, 5 Nov 2026' }
    position = @{ sector = 'Ireland Public Sector'; status = 'Active'; opps = '1 open (EUR 220,000), owned by you'; primary = 'Sample Opportunity November 1 · In Negotiation · close 15 Dec 2026'; other = 'No other open opportunities'; lastMeeting = '2 Nov 2026'; plan = 'Draft. Next review 15 Dec 2026' }
    signals = @( @{ t = 'Regional expansion'; m = 'Irish public-sector news (sample) · 6 Nov 2026'; rel = 'High'; cls = 'p-green' }, @{ t = 'Public sector growth plan'; m = 'Sample news · 4 Nov 2026'; rel = 'Medium'; cls = 'p-amber' }, @{ t = 'New regional lead'; m = 'Sample news · 2 Nov 2026'; rel = 'Low'; cls = 'p-grey' } )
    interactions = @( @{ src = 'Outlook'; t = 'Kickoff agenda draft'; m = 'Shared with regional lead · 5 Nov' }, @{ src = 'Teams'; t = 'Shared services question'; m = 'Chat with programme team · 3 Nov' } )
    contract = @{ name = 'Regional expansion SOW (test entry)'; end = '21 Jan 2027'; days = '70 days'; band = 'p-green' }
    kantata = 'Not connected. Pending field mapping (step 5.1)'
    steps = @( @('Signal', 'Regional expansion (6 Nov 2026, Irish public-sector news)'), @('Customer implication', 'Shared services and regional rollout drive the next phase'), @('Relevant Version 1 capability', 'Process automation, OFF-PROC-03 (Ireland public catalogue)'), @('Supporting source', 'Irish public-sector news (sample), 6 Nov 2026'), @('Seller action', 'Agree the kickoff agenda and the SOW renewal approach') ) }
)

function Get-Initials($n) { return (($n -split ' ') | ForEach-Object { $_.Substring(0, 1) }) -join '' }

function Get-Brief($m) {
  $c = $m.contact; $p = $m.position
  $prio = ($c.priorities | ForEach-Object { '<li>' + $_ + '</li>' }) -join ''
  $sigs = ''
  foreach ($s in $m.signals) { $sigs += '<div class="mp-item"><div class="mp-ico">&#9733;</div><div class="mp-txt"><div class="t">' + $s.t + '</div><div class="m">' + $s.m + '</div></div><span class="pill ' + $s.cls + '">' + $s.rel + '</span></div>' }
  $ints = ''
  foreach ($i in $m.interactions) { $ico = if ($i.src -eq 'Teams') { 'T' } else { 'O' }; $ints += '<div class="mp-item"><div class="mp-ico src-' + $i.src.ToLower() + '">' + $ico + '</div><div class="mp-txt"><div class="t">' + $i.t + '</div><div class="m">' + $i.m + '</div></div></div>' }
  $steps = ''
  foreach ($st in $m.steps) { $steps += '<div class="mp-step"><span class="mp-step-ico">&#9679;</span><div><div class="t">' + $st[0] + '</div><div class="m">' + $st[1] + '</div></div></div>' }
  $ctr = $m.contract
  return '<div class="mp-grid">' +
    '<section class="panel mp-card"><div class="phead"><div class="badge">&#9787;</div><div><h2>Contact brief</h2><div class="sub">Sample Account ' + $m.account.Replace('Sample Account ', '') + '</div></div></div>' +
      '<div class="mp-person"><div class="mp-avatar">' + $c.initials + '</div><div><div class="t">' + $c.name + '</div><div class="m">' + $c.role + '</div><div class="lock">LinkedIn Sales Navigator: pending DPIA sign-off</div></div></div>' +
      '<div class="kv-row"><span>Role and remit</span><span>' + $c.remit + '</span></div>' +
      '<div class="kv-row"><span>Relationship</span><span class="pill ' + $c.relPill + '">' + $c.rel + '</span></div>' +
      '<div class="kv-row"><span>Known priorities</span><span><ul class="mp-list">' + $prio + '</ul></span></div>' +
      '<div class="kv-row"><span>Recent interaction</span><span>' + $c.last + '</span></div></section>' +
    '<section class="panel mp-card"><div class="phead"><div class="badge">&#9650;</div><div><h2>Customer and opportunity position</h2><div class="sub">Dynamics 365</div></div><span class="spacer"></span><span class="pill p-blue p-plain">' + $p.sector + '</span></div>' +
      '<div class="kv-row"><span>Account status</span><span class="pill p-green">' + $p.status + '</span></div>' +
      '<div class="kv-row"><span>Active opportunities</span><span>' + $p.opps + '</span></div>' +
      '<div class="kv-row"><span>Primary opportunity</span><span>' + $p.primary + '</span></div>' +
      '<div class="kv-row"><span>Other opportunities</span><span>' + $p.other + '</span></div>' +
      '<div class="kv-row"><span>Renewal</span><span class="pill ' + $ctr.band + '">' + $ctr.end + ' · ' + $ctr.days + '</span></div>' +
      '<div class="kv-row"><span>Last meeting</span><span>' + $p.lastMeeting + '</span></div>' +
      '<div class="kv-row"><span>Account plan</span><span>' + $p.plan + '</span></div></section>' +
    '<section class="panel mp-card"><div class="phead"><div class="badge">&#9733;</div><div><h2>Customer plans and signals</h2><div class="sub">Approved sources, with relevance</div></div></div>' + $sigs + '</section>' +
    '<section class="panel mp-card"><div class="phead"><div class="badge">&#9993;</div><div><h2>Recent Outlook and Teams interactions</h2><div class="sub">Your own items only</div></div></div>' + $ints + '<a class="mp-more" href="#">View all interactions &rsaquo;</a></section>' +
    '<section class="panel mp-card"><div class="phead"><div class="badge">&#9632;</div><div><h2>Sirion contract and Kantata delivery</h2><div class="sub">Test entries until integrations are mapped</div></div></div>' +
      '<div class="mp-sys"><div class="mp-sys-name">Sirion</div><div class="kv-row"><span>Contract</span><span>' + $ctr.name + '</span></div><div class="kv-row"><span>End date</span><span>' + $ctr.end + '</span></div></div>' +
      '<div class="mp-sys"><div class="mp-sys-name">Kantata</div><div class="kv-row"><span>Delivery context</span><span>' + $m.kantata + '</span></div></div></section>' +
    '<section class="panel mp-card"><div class="phead"><div class="badge">&#10022;</div><div><h2>From insight to action</h2><div class="sub">AI-generated steps are for seller review</div></div></div>' + $steps +
      '<div style="margin-top:10px"><button class="btn sm" type="button" data-status="Action created">Create action</button></div></section>' +
    '</div>'
}

$options = ($meetings | ForEach-Object { $lbl = $_.day + ', ' + $_.time + ' · ' + $_.account + ' · ' + $_.title; '<option value="' + $_.id + '">' + $lbl + '</option>' }) -join ''
$seg = '<section class="panel mp-toolbar"><div class="mp-toolbar-row"><div class="seg"><span class="on" data-view="today" aria-pressed="true">Today</span><span data-view="week" aria-pressed="false">This week</span></div>' + '<select class="sel mp-select" data-meeting-select aria-label="Select meeting">' + $options + '</select>' + '<span class="pill p-green" data-meeting-status>Brief ready</span><button class="btn" type="button" data-refresh>Refresh preparation</button></div><div class="meta">Preparation is generated only for the selected meeting.</div></section>'
$todayList = '<div data-view-block="today"><section class="panel"><div class="phead"><div class="badge">&#9638;</div><div><h2>Today''s meetings</h2><div class="sub">Select a meeting to view its brief</div></div></div><div class="body">'
$weekList = '<div data-view-block="week" hidden><section class="panel"><div class="phead"><div class="badge">&#9638;</div><div><h2>This week''s meetings</h2><div class="sub">Customer meetings, 13 to 16 November</div></div></div><div class="body">'
foreach ($m in $meetings) {
  $row = '<div class="mp-row" data-select-meeting="' + $m.id + '" role="button" tabindex="0"><div class="mp-time">' + $m.time + '</div><div class="mp-row-txt"><div class="t">' + $m.title + ' · ' + $m.account + '</div><div class="m">' + $m.day + ' · ' + $m.attendees + '</div></div><span class="pill ' + $m.pill + '" data-state>' + $m.status + '</span></div>'
  if ($m.view -eq 'today') { $todayList += $row } else { $weekList += $row }
  if ($m.view -eq 'week') { }
}
$todayList += '</div></section></div>'
$weekList += '</div></section></div>'
# week view shows every meeting
$weekAll = '<div data-view-block="week" hidden><section class="panel"><div class="phead"><div class="badge">&#9638;</div><div><h2>This week''s meetings</h2><div class="sub">Customer meetings, 13 to 16 November</div></div></div><div class="body">'
foreach ($m in $meetings) { $weekAll += '<div class="mp-row" data-select-meeting="' + $m.id + '" role="button" tabindex="0"><div class="mp-time">' + $m.time + '</div><div class="mp-row-txt"><div class="t">' + $m.title + ' · ' + $m.account + '</div><div class="m">' + $m.day + ' · ' + $m.attendees + '</div></div><span class="pill ' + $m.pill + '" data-state>' + $m.status + '</span></div>' }
$weekAll += '</div></section></div>'

$blocks = ''
foreach ($m in $meetings) {
  if ($m.id -eq 'unmatched') {
    $blocks += '<div class="brief" data-brief="unmatched" data-prepared="0" data-label="No CRM match" data-pill="p-red"><div class="brief-empty"><section class="panel mp-card"><div class="phead"><div class="badge">&#9888;</div><div><h2>No CRM match. Brief not generated</h2><div class="sub">Fri 13 Nov, 14:00. Attendee domain is not in CRM</div></div></div><div class="kv-row"><span>Next step</span><span>Match the attendee to an account to generate a brief</span></div><div style="margin-top:12px"><button class="btn out sm" type="button" data-match-brief>Match to account</button></div></section></div></div>' + "`n"
    continue
  }
  $empty = '<div class="brief-empty"><section class="panel mp-card"><div class="phead"><div class="badge">&#9787;</div><div><h2>Brief not prepared</h2><div class="sub">' + $m.title + ' · ' + $m.account + ' · ' + $m.day + ' ' + $m.time + '</div></div></div><div class="kv-row"><span>Sources</span><span>CRM, Outlook calendar and approved news for this sector</span></div><div style="margin-top:12px"><button class="btn" type="button" data-prepare="' + $m.id + '">Prepare brief</button></div></section></div>'
  $content = '<div class="brief-content"' + $(if ($m.prepared -eq '1') { '' } else { ' hidden' }) + '>' + (Get-Brief $m) + '</div>'
  $blocks += '<div class="brief" data-brief="' + $m.id + '" data-prepared="' + $m.prepared + '" data-label="' + $m.label + '" data-pill="' + $m.pill + '">' + $empty + $content + '</div>' + "`n"
}

$meetBody = "`n" + $seg + "`n" + $todayList + "`n" + $weekAll + "`n" + $blocks

