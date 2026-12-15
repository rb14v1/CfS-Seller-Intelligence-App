# Seller Intelligence: build pack

Local build pack for the Seller Intelligence app, built from the Beginner Build Guide (v1.0, November 2026) and the Implementation Plan (v4.0).

## Scope

This pack contains specifications, test data and a verification script. It does not create anything in Dynamics 365, Dataverse, Power Automate or Copilot Studio. Those steps need a development environment and maker access, and are carried out by the CRM administrator following the build guide.

## Fixed values

| Item | Value |
|---|---|
| Reference date | Thursday 12 November 2026 (2026-11-12) |
| Daily notification cap | 10 non-critical items per seller (proposed, sponsor approval pending) |
| Renewal reminder lead times | 90, 60, 30 days before contract end (proposed, sponsor approval pending) |
| Renewal band colours | Red 30 days or less, amber 31 to 60, green 61 to 90 (plan section 8.4) |
| Solution name | Seller Intelligence (`SellerIntelligence`) |
| Prefix | `si_` |

## Contents

| Folder | File | Purpose |
|---|---|---|
| 01_setup | [naming_and_log.md](01_setup/naming_and_log.md) | Naming rules, build log template, environment checklist (guide Part A) |
| 02_data_model | [columns.csv](02_data_model/columns.csv) | Every new table and column, with type, choices and notes (guide Part B) |
| 03_alert_rules | [alert_rules.md](03_alert_rules/alert_rules.md) | Alert rules from Table C1 with severity, owner and event key (guide Part C) |
| 04_flows | [flow_specs.md](04_flows/flow_specs.md) | Flow specifications: alert checks, renewals, digest, Teams, critical alerts (guide Parts C, E, F) |
| 05_agent | [meeting_brief_agent.md](05_agent/meeting_brief_agent.md) | Meeting Brief agent specification and guardrails (guide Part H) |
| 06_test | [test_pack.md](06_test/test_pack.md) | Table J1 tests and AG-01 to AG-08 acceptance tests (guide Part J, plan Annex B) |
| 06_test | [sample_data.csv](06_test/sample_data.csv) | Fictional test sellers, accounts, contracts and opportunities |
| 02_data_model | [access_rules.md](02_data_model/access_rules.md) | SSO sign-in, role access (Seller, Manager, CCO, DCO, Admin), per-system record scope, team activity rules (confirmed 16 Nov 2026) |
| 08_preview | [seller_home.html](08_preview/seller_home.html), [notifications.html](08_preview/notifications.html), [meetings.html](08_preview/meetings.html), [pipeline.html](08_preview/pipeline.html), [renewals.html](08_preview/renewals.html), [accounts.html](08_preview/accounts.html), [team.html](08_preview/team.html), [settings.html](08_preview/settings.html) | Conceptual mock-up pages with sample data, sharing [styles.css](08_preview/styles.css) |
| 07_verify | [verify_dates.ps1](07_verify/verify_dates.ps1) | Recalculates day counts, renewal bands, reminders and pipeline exceptions from the reference date and checks the sample data. Run with PowerShell: `.\07_verify\verify_dates.ps1` |

## Data rules

- All sample names are fictional. Do not add real organisation names, real people or publisher headlines to test data (plan section 6.2, Annex A).
- Every day count and band is calculated from 2026-11-12, not from the date the test runs.
- LinkedIn data is excluded until the DPIA is signed (plan step 3.8; guide Part I).
- Sirion and Kantata are not connected. Contract end dates in the sample data are test entries.

## Open items before go-live

| Ref | Item | Owner |
|---|---|---|
| O-01 | Named deputy for the offerings content | Product team |
| O-02 | Confirm renewal lead times and daily cap of 10 | Sponsor group |
| O-03 | Confirm Sales Navigator licence terms | CRM administrator |
| DPIA | Signed DPIA and LinkedIn data specification | Data protection lead |
| Sirion | Confirmed contract end date field mapping | Integration owners |
