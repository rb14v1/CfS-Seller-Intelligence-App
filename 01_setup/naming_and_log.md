# Naming rules and build log

## Naming rules (guide step A3)

| Item type | Name | Notes |
|---|---|---|
| Solution | Seller Intelligence (`SellerIntelligence`) | No spaces in the unique name |
| Prefix | `si_` | Applies to all new tables, columns, views, flows and agent topics |
| Tables | `si_sellerAlert`, `si_briefingItem`, `si_sellerPreference`, `si_accountPlan` | Display names: Seller Alert, Briefing Item, Seller Preference, Account Plan |
| Flows | `Rule check: <rule name>`, `Renewal reminders`, `Daily digest`, `Teams high-severity alert`, `Critical alert pass-through` | Name each flow for one rule or one job |
| Views | `Pipeline: Opportunities requiring attention`, `Renewals (next 90 days)`, `Actions due` | As named in the guide |
| Agent | `Meeting Brief` | Read-only |
| Dates | Day, month, year (for example, 12 Nov 2026) | |
| Time | 24-hour, seller's local time zone | |

## Environment checklist (guide step A1)

| Check | Result |
|---|---|
| Environment name shows development or test | |
| Not production | |
| Solution created, publisher noted | |
| Maker access: Power Apps, Power Automate, Copilot Studio in same environment | |
| Security lead has issued role matrix (step B6) | |
| DPIA status for LinkedIn recorded (Part I) | |

## Build log

| Date | Step | What was done | Name or value created | Result | By |
|---|---|---|---|---|---|
| | A1 | | | | |
| | A2 | | Seller Intelligence | | |
| | A4 | Reference date set | 12 Nov 2026 | | |

## Deviations and proposals

| Date | Item | Deviation or proposal | Approver | Status |
|---|---|---|---|---|
| | Daily cap | 10 non-critical items per day (proposed, O-02) | Sponsor group | Pending |
| | Renewal lead times | 90, 60, 30 days (proposed, O-02) | Sponsor group | Pending |
| | Column type substitutions (guide step B1) | Record any nearest-type substitution here | CRM administrator | |
