# Alert rules

Source: guide Table C1, plan section 8.2. Each rule creates one Seller Alert per business event. Thresholds marked TO CONFIRM are not set in either document and must be agreed with Commercial Operations before the flow is turned on.

## Rule register

| Code | Rule | Condition | Severity | Owner (alert recipient) | Threshold | Flow |
|---|---|---|---|---|---|---|
| CLOSE_DATE | Close date at risk | Expected close date moved later, or is before the reference date, and stage is not Closed | High | Opportunity owner | Any movement or past date | Rule check: close date at risk |
| APPROVAL | Approval required | Approval pending longer than the agreed limit | High | Opportunity owner and approver | TO CONFIRM (days) | Rule check: approval required |
| ACTIVITY | No recent activity | No meaningful activity for 21 days in In Negotiation, or 30 days in Develop Proposal | Medium | Opportunity owner | 21 days (In Negotiation); 30 days (Develop Proposal) | Rule check: no recent activity |
| STAGE_AGE | Stage ageing | Opportunity in the same stage longer than the agreed limit | Medium | Opportunity owner | TO CONFIRM (days per stage) | Rule check: stage ageing |
| NEXT_ACTION | Missing next action | No next action set, or next action overdue by more than one working day | Medium | Opportunity owner | 1 working day overdue | Rule check: missing next action |
| RENEWAL | Renewal window | Contract end date within 90, 60 or 30 days | Medium; High within 30 days | Account owner | 90, 60, 30 days | Renewal reminders (see flow_specs.md) |
| MEETING | Meeting preparation available | Customer meeting in the calendar for the next working day | High | Meeting owner | Next working day | Meeting brief flow (guide H8) |
| CONTROL | Critical control alert | A control such as an unsigned DPIA blocks a feature | Critical (never suppressed) | Named control owner | Event-driven | Critical alert pass-through (flow_specs.md) |

## Event key

Format: `<CODE>|<record GUID>|<qualifier>`

| Rule | Qualifier |
|---|---|
| CLOSE_DATE | Expected close date value, so a further move creates a new event |
| APPROVAL | Approval record ID |
| ACTIVITY | Stage name |
| STAGE_AGE | Stage name |
| NEXT_ACTION | Next action date value |
| RENEWAL | Window in days (90, 60 or 30) |
| MEETING | Calendar event ID |
| CONTROL | Control name |

Before creating a row, the flow checks whether a Seller Alert with the same key and status not Closed exists. If it does, it creates nothing.

## Rule parameters

| Parameter | Value | Status |
|---|---|---|
| Activity window, In Negotiation | 21 days | Guide C1 |
| Activity window, Develop Proposal | 30 days | Guide C1 |
| Approval pending limit | TO CONFIRM | Not in source documents |
| Stage ageing limit per stage | TO CONFIRM | Not in source documents |
| Missing next action grace | 1 working day | Guide C1 |
| Renewal windows | 90, 60, 30 days | Proposed, O-02 |

## Test cases per rule

| Rule | Test data | Expected result |
|---|---|---|
| CLOSE_DATE | Opportunity OPP-1002 with close date before 12 Nov 2026 | One Seller Alert, severity High |
| NEXT_ACTION | Opportunity OPP-1004 with next action date 9 Nov 2026 | One Seller Alert, severity Medium |
| ACTIVITY | Opportunity OPP-1005 in In Negotiation, last activity 20 Oct 2026 | One Seller Alert, severity Medium |
| RENEWAL | Account ACC-1005, end date 12 Dec 2026 (30 days) | One task and one Seller Alert, severity High |
| Re-run | Any rule run twice on the same data | No second row with the same key |
