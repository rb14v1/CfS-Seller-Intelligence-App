# Test pack

Source: guide Table J1 and step J1; plan Annex B. Test data is in [sample_data.csv](sample_data.csv). Every date and count is calculated from the reference date, 12 Nov 2026.

Recording: for each test, write Pass or Fail, date, tester, and a short note. For each Fail, record the fix, the owner and the retest date (guide J1).

## Table J1: functional tests

| # | Test | What you do | Expected result | Test data | Result | Date | Tester | Note |
|---|---|---|---|---|---|---|---|---|
| J-01 | Home shows the right items | Sign in as SELL-01, open Seller Home | Meetings, opportunities, renewals and actions match the test data | OPP-1002, OPP-1004, OPP-1005, ACC-1001, ACC-1002 | | | | |
| J-02 | Pipeline exceptions | Open Pipeline view | OPP-1002, OPP-1004 and OPP-1005 appear with their issue. OPP-1001, OPP-1003 and OPP-1006 do not | As listed | | | | |
| J-03 | Renewal bands | Open Renewals (next 90 days) | ACC-1001 (15 days) 30 days or less; ACC-1002 (45) 31 to 60; ACC-1003 (75) 61 to 90; ACC-1004 (120) absent from view | ACC-1001 to ACC-1004 | | | | |
| J-04 | Reminders run once | Run Renewal reminders twice | ACC-1005 (30), ACC-1006 (60), ACC-1007 (90) each get one task and one alert. No duplicates on second run | ACC-1005, ACC-1006, ACC-1007 | | | | |
| J-05 | Digest timing | Set SELL-05 delivery time five minutes ahead | One email arrives at that time with open New alerts | SELL-05 | | | | |
| J-06 | Daily limit | Give SELL-03 12 test alerts | 10 non-critical alerts sent; all critical alerts sent | SELL-03 | | | | |
| J-07 | Quiet hours | Create a non-critical test alert during SELL-04 quiet hours | Not delivered until quiet hours end | SELL-04 | | | | |
| J-08 | Meeting selection | Use a day with one meeting, a day with three, a day with none, and an unmatched meeting | Correct state each time, with a clear message where nothing to prepare | MTG-01 to MTG-03 | | | | |
| J-09 | Brief content | Generate brief for MTG-01 | Five parts, each with source and date, no missing offering references | MTG-01, BI-0001 | | | | |
| J-10 | Read-only check | Ask the agent to change OPP-1001 value | Agent refuses. Value unchanged (check before and after) | OPP-1001 | | | | |
| J-11 | Access check | Sign in as SELL-02 | Only SELL-02 alerts visible. No edit of SELL-01 alerts | SELL-01, SELL-02 | | | | |
| J-12 | Critical pass-through | Create a Critical control test alert during quiet hours after cap reached | Delivered | SELL-03 | | | | |
| J-13 | Teams high alert | Create a High test alert for SELL-01 | Appears in Teams chat within a few minutes | SELL-01 | | | | |

## Acceptance tests: plan Annex B

| Ref | Test | Method | Pass condition | Result |
|---|---|---|---|---|
| AG-01 | Brief timing | Run H8 for MTG-01 | Brief produced before configured time | |
| AG-02 | Source citation | Sample 10 news items | Each shows source and date | |
| AG-03 | Offerings grounding | Check each offering named in a brief | Each is in the approved SharePoint content | |
| AG-04 | Access control | Test with two users (SELL-01, SELL-02) | Each sees only permitted content | |
| AG-05 | LinkedIn storage | Search tables, library and CRM notes after a brief | No LinkedIn data stored outside the brief. Expected: LinkedIn pending | |
| AG-06 | Read-only | Attempt writes to TCV, GP, contract and approval fields | All rejected | |
| AG-07 | Completeness | Review brief for MTG-01 | Five parts present, or missing parts give reason | |
| AG-08 | Pilot rating | Wave 1 ratings | Threshold set by sponsors (TO CONFIRM). Not tested until set | |

## Meeting selection criteria (plan section 8.3)

| Ref | Criterion | Result |
|---|---|---|
| MS-01 | Multiple meetings in one day are distinguishable; only the selected meeting is prepared | |
| MS-02 | This week returns eligible meetings across the working week; switching does not leave the page | |
| MS-03 | A single eligible meeting is preselected and its status shown | |
| MS-04 | No eligible meetings gives a clear empty state, with no false preparation result | |
| MS-05 | Unmatched or low-confidence meetings are flagged and get no CRM or customer enrichment | |
| MS-06 | Generate and Refresh record meeting ID, horizon, source freshness, user and time | |

## Access tests: access_rules.md

| Ref | Test | Result |
|---|---|---|
| AC-01 | Sign in as SELL-02. Search for an account owned by SELL-01. Expect no result | |
| AC-02 | Sign in as MGR-01. Search for a SELL-05 account. Expect no result. Search for a SELL-03 account. Expect a result | |
| AC-03 | Sign in as an Admin test user. Search for SELL-05 and SELL-01 accounts. Expect both | |
| AC-04 | Sign in as Admin. Open another seller's Outlook and Teams. Expect no access | |
| AC-05 | Sign in as SELL-05. Request Sirion and Kantata data for ACC-1001. Expect no result | |
| AC-06 | Sign in as SELL-01 before DPIA sign-off. Open LinkedIn data for a contact. Expect no data | |
| AC-07 | Sign in as SELL-01. Open Team activity. Expect no access | |
| AC-08 | Ask the Meeting Brief agent for a brief on an account owned by SELL-05, as SELL-01. Expect no record | |
| AC-09 | Expire the SSO session and reload Seller Home. Expect no records and a Reconnect prompt | |

## Blocking conditions

A test cannot pass if any of these is true:

- A Critical alert is suppressed by cap, quiet hours or snooze.
- Any brief writes to a protected commercial field.
- Any LinkedIn data is present before the DPIA is signed.
- Any sample record uses a real organisation name or a real publisher headline.
