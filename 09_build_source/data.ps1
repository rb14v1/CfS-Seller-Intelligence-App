$accounts = @(
  @{ id = '1001'; name = 'Sample Account Alpha'; sector = 'Private Sector'; ccy = 'EUR'; owner = '01'; health = 'Strong'; plan = 'Draft'; review = '15 Dec 2026'; contractEnd = '27 Nov 2026'; days = 15; reminder = '90, 60, 30 days' },
  @{ id = '1002'; name = 'Sample Account Bravo'; sector = 'Financial Services'; ccy = 'EUR'; owner = '01'; health = 'Stable'; plan = 'Draft'; review = '10 Jan 2027'; contractEnd = '27 Dec 2026'; days = 45; reminder = '90, 60, 30 days' },
  @{ id = '1003'; name = 'Sample Account Charlie'; sector = 'Ireland Public Sector'; ccy = 'EUR'; owner = '02'; health = 'Stable'; plan = 'Draft'; review = '8 Jan 2027'; contractEnd = '26 Jan 2027'; days = 75; reminder = '180, 120, 60 days' },
  @{ id = '1004'; name = 'Sample Account Delta'; sector = 'UK Public Sector'; ccy = 'GBP'; owner = '02'; health = 'Stable'; plan = 'Draft'; review = '20 Dec 2026'; contractEnd = '12 Mar 2027'; days = 120; reminder = '180, 120, 60 days' },
  @{ id = '1005'; name = 'Sample Account Echo'; sector = 'Private Sector'; ccy = 'EUR'; owner = '03'; health = 'At risk'; plan = 'In progress'; review = '18 Dec 2026'; contractEnd = '12 Dec 2026'; days = 30; reminder = '90, 60, 30 days' },
  @{ id = '1006'; name = 'Sample Account Foxtrot'; sector = 'Private Sector'; ccy = 'EUR'; owner = '03'; health = 'Strong'; plan = 'Reviewed'; review = '4 Jan 2027'; contractEnd = '11 Jan 2027'; days = 60; reminder = '90, 60, 30 days' },
  @{ id = '1007'; name = 'Sample Account Golf'; sector = 'UK Public Sector'; ccy = 'GBP'; owner = '04'; health = 'Stable'; plan = 'Draft'; review = '22 Dec 2026'; contractEnd = '10 Feb 2027'; days = 90; reminder = '180, 120, 60 days' },
  @{ id = '1008'; name = 'Sample Account Hotel'; sector = 'Ireland Public Sector'; ccy = 'EUR'; owner = '05'; health = 'Stable'; plan = 'Draft'; review = '15 Jan 2027'; contractEnd = '14 May 2027'; days = 183; reminder = '180, 120, 60 days' },
  @{ id = '1009'; name = 'Sample Account India'; sector = 'Private Sector'; ccy = 'EUR'; owner = '05'; health = 'Stable'; plan = 'Draft'; review = '29 Jan 2027'; contractEnd = 'No end date'; days = $null; reminder = '90, 60, 30 days' },
  @{ id = '1010'; name = 'Sample Account Juliet'; sector = 'UK Public Sector'; ccy = 'GBP'; owner = '06'; health = 'At risk'; plan = 'In progress'; review = '18 Dec 2026'; contractEnd = '3 Dec 2026'; days = 21; reminder = '180, 120, 60 days' },
  @{ id = '1011'; name = 'Sample Account Kilo'; sector = 'Ireland Public Sector'; ccy = 'EUR'; owner = '06'; health = 'Stable'; plan = 'Draft'; review = '2 Feb 2027'; contractEnd = '2 Feb 2027'; days = 82; reminder = '180, 120, 60 days' },
  @{ id = '1012'; name = 'Sample Account Lima'; sector = 'UK Public Sector'; ccy = 'GBP'; owner = '01'; health = 'Strong'; plan = 'Draft'; review = '11 Dec 2026'; contractEnd = '2 Dec 2026'; days = 20; reminder = '180, 120, 60 days' },
  @{ id = '1013'; name = 'Sample Account Mike'; sector = 'Financial Services'; ccy = 'EUR'; owner = '01'; health = 'Stable'; plan = 'Draft'; review = '18 Dec 2026'; contractEnd = '6 Jan 2027'; days = 55; reminder = '90, 60, 30 days' },
  @{ id = '1014'; name = 'Sample Account November'; sector = 'Ireland Public Sector'; ccy = 'EUR'; owner = '01'; health = 'Strong'; plan = 'Draft'; review = '15 Dec 2026'; contractEnd = '21 Jan 2027'; days = 70; reminder = '180, 120, 60 days' }
)

$opps = @(
  @{ id = '1001'; acct = '1001'; stage = 'Qualify'; value = 85000; ccy = 'EUR'; close = '15 Dec 2026'; status = 'On track' },
  @{ id = '1018'; acct = '1001'; stage = 'Develop Proposal'; value = 64000; ccy = 'EUR'; close = '22 Dec 2026'; status = 'On track' },
  @{ id = '1019'; acct = '1001'; stage = 'Discover'; value = 38000; ccy = 'EUR'; close = '12 Feb 2027'; status = 'On track' },
  @{ id = '1020'; acct = '1001'; stage = 'Qualify'; value = 27000; ccy = 'EUR'; close = '5 Mar 2027'; status = 'On track' },
  @{ id = '1021'; acct = '1001'; stage = 'In Negotiation'; value = 140000; ccy = 'EUR'; close = '4 Dec 2026'; status = 'On track' },
  @{ id = '1002'; acct = '1002'; stage = 'Qualify'; value = 120000; ccy = 'EUR'; close = '5 Nov 2026'; status = 'Close date at risk' },
  @{ id = '1015'; acct = '1013'; stage = 'Develop Proposal'; value = 110000; ccy = 'EUR'; close = '18 Dec 2026'; status = 'On track' },
  @{ id = '1003'; acct = '1003'; stage = 'Develop Proposal'; value = 64000; ccy = 'EUR'; close = '18 Dec 2026'; status = 'On track' },
  @{ id = '1004'; acct = '1004'; stage = 'Develop Proposal'; value = 215000; ccy = 'GBP'; close = '4 Dec 2026'; status = 'Missing next action' },
  @{ id = '1005'; acct = '1005'; stage = 'In Negotiation'; value = 410000; ccy = 'EUR'; close = '30 Nov 2026'; status = 'No recent activity' },
  @{ id = '1007'; acct = '1007'; stage = 'In Negotiation'; value = 155000; ccy = 'GBP'; close = '10 Nov 2026'; status = 'Close date at risk' },
  @{ id = '1008'; acct = '1007'; stage = 'Develop Proposal'; value = 82000; ccy = 'GBP'; close = '11 Dec 2026'; status = 'Missing next action' },
  @{ id = '1009'; acct = '1008'; stage = 'In Negotiation'; value = 310000; ccy = 'EUR'; close = '8 Dec 2026'; status = 'No recent activity' },
  @{ id = '1010'; acct = '1009'; stage = 'Develop Proposal'; value = 42000; ccy = 'EUR'; close = '27 Nov 2026'; status = 'On track' },
  @{ id = '1011'; acct = '1010'; stage = 'Discover'; value = 65000; ccy = 'GBP'; close = '30 Oct 2026'; status = 'Close date at risk' },
  @{ id = '1012'; acct = '1011'; stage = 'Develop Proposal'; value = 150000; ccy = 'EUR'; close = '20 Dec 2026'; status = 'Missing next action' },
  @{ id = '1013'; acct = '1010'; stage = 'In Negotiation'; value = 84000; ccy = 'GBP'; close = '1 Dec 2026'; status = 'On track' },
  @{ id = '1014'; acct = '1012'; stage = 'Qualify'; value = 39000; ccy = 'GBP'; close = '10 Dec 2026'; status = 'On track' },
  @{ id = '1016'; acct = '1014'; stage = 'In Negotiation'; value = 220000; ccy = 'EUR'; close = '15 Dec 2026'; status = 'On track' },
  @{ id = '1017'; acct = '1012'; stage = 'Discover'; value = 26000; ccy = 'GBP'; close = '29 Jan 2027'; status = 'On track' }
)

$sectorList = @(
  @{ key = 'private'; file = 'insights_private.html'; name = 'Private Sector'; reminder = '90, 60, 30 days'; ccy = 'EUR'; note = 'Private template. Reminders at 90, 60 and 30 days. Route to market is direct negotiation.' },
  @{ key = 'fs'; file = 'insights_financial.html'; name = 'Financial Services'; reminder = '90, 60, 30 days'; ccy = 'EUR'; note = 'Financial services template. Third-party review milestones apply before award. Route to market is vendor framework.' },
  @{ key = 'ireland'; file = 'insights_ireland.html'; name = 'Ireland Public Sector'; reminder = '180, 120, 60 days'; ccy = 'EUR'; note = 'Ireland public template. Procurement check before award. Budget year ends 31 December.' },
  @{ key = 'uk'; file = 'insights_uk.html'; name = 'UK Public Sector'; reminder = '180, 120, 60 days'; ccy = 'GBP'; note = 'UK public template. Procurement check before award. Budget year ends 31 March.' }
)
