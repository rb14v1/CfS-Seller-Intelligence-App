# Flow specifications

Build in Power Automate, in the same environment as the solution. Name each flow as in [naming_and_log.md](../01_setup/naming_and_log.md). Build one flow per rule (guide C4) so a failure is easy to trace.

## F-01 Rule check (pattern for every rule in alert_rules.md)

| Setting | Value |
|---|---|
| Trigger | Recurrence, daily, 06:00 local time |
| Step 1 | List rows (Opportunity). Filter by the rule condition, plus Status open (not Won or Lost) |
| Step 2 | Apply to each. Check for existing Seller Alert with the same business event key and status not Closed |
| Step 3 | Condition: no existing row. If true, Add a new row (Seller Alert) |
| Fields set | Alert title (rule name and opportunity name), Alert type, Severity, Source (rule name), Related opportunity, Related account, Owner, Due date (per rule), Status New, Business event key |
| Error handling | Configure run after on the Add row action: on failure, send a message to the CRM administrator |

Test: run once, confirm one row per test opportunity. Run again, confirm no new rows.

## F-02 Renewal reminders

| Setting | Value |
|---|---|
| Name | Renewal reminders |
| Trigger | Recurrence, daily, 07:00 local time |
| Step 1 | List rows (Account). Filter: Days to contract end equal to 90, 60 or 30 |
| Step 2 | Apply to each. Compute key `RENEWAL\|<account GUID>\|<days>` |
| Step 3 | Condition: no Seller Alert with that key. If true: |
| Step 3a | Add a row (Task). Subject: Renewal window: [days] days. Regarding: account. Owner: account owner. Due date: two working days from today |
| Step 3b | Add a row (Seller Alert) with alert type Renewal window, severity Medium (High if 30 days), key as above |

Status: lead times are proposals (O-02). Do not turn on for live sellers until confirmed.

Test: run twice with test accounts at 15, 45, 75 and 120 days. Only the accounts at 30, 60 or 90 days trigger; confirm one task and one alert each, with no duplicates on the second run.

## F-03 Daily digest

| Setting | Value |
|---|---|
| Name | Daily digest |
| Trigger | Recurrence, hourly |
| Step 1 | List rows (Seller Preference). Filter: delivery time hour equals current hour in each time zone |
| Step 2 | Apply to each seller. Condition: today is in Working days. Condition: current time is outside quiet hours |
| Step 3 | List rows (Seller Alert). Filter: Owner equals seller, Status equals New, Severity not Critical |
| Step 4 | Apply daily cap (see F-05) |
| Step 5 | Send email (Outlook). Body grouped by severity, one line per alert with title, severity and link |

Email channel only in this flow. Respect Channel for summary: skip the send if Email is not selected.

Test: set one test seller's delivery time five minutes ahead, confirm one email at that time. Set a non-working day, confirm no email.

## F-04 Teams high-severity alert

| Setting | Value |
|---|---|
| Name | Teams high-severity alert |
| Trigger | When a row is added (Seller Alert) |
| Condition | Severity equals High or Critical |
| Condition | Channel for summary includes Teams |
| Action | Post a message in the seller's Teams chat: alert title and link |
| Suppression | Non-critical items are subject to quiet hours and the daily cap. Critical items bypass both (F-06) |

Teams posting uses the connection in your environment. If it fails, check the connection named on the failed step.

Test: create one High test alert, confirm it reaches the seller's Teams chat within a few minutes.

## F-05 Daily cap

| Rule | Value |
|---|---|
| Count | Seller Alerts sent today to the seller, excluding Critical |
| Limit | 10 (proposed, O-02) |
| Above limit | Do not send. Keep the row with status New for the next digest |
| Critical | Always sent. Exempt from cap, quiet hours and snooze |

Test: give one seller 12 test alerts, confirm 10 non-critical alerts and all critical alerts are sent.

## F-06 Critical alert pass-through

| Setting | Value |
|---|---|
| Name | Critical alert pass-through |
| Trigger | When a row is added (Seller Alert) |
| Condition | Severity equals Critical |
| Action | Send to the owner by email and Teams immediately |
| Rule | Ignores the daily cap, quiet hours and snooze |

Test: create a test control alert for an unsigned DPIA during quiet hours. Confirm delivery.

## F-07 Meeting brief delivery

Covered in [meeting_brief_agent.md](../05_agent/meeting_brief_agent.md), section H8.

## F-08 Meeting capture filter

Applies before any meeting is shown, counted or briefed. Rules are applied in order. No whitelist of internal meeting types is kept.

| Item | Specification |
|---|---|
| Source | Microsoft Graph calendar events for the signed-in seller, next working day |
| Step 1: exclude cancelled | `isCancelled` equals true → exclude |
| Step 2: exclude private | `sensitivity` equals `private` or `personal` → exclude |
| Step 3: exclude free time | `showAs` equals `free` (focus time, blocked time) → exclude |
| Step 4: require external attendee | At least one attendee whose email domain is not the Version 1 domain → keep. Otherwise exclude |
| Step 5: match to account | Attendee domain matches one Account. Zero matches → "No CRM match", no brief. Two or more → seller selects |
| Counts | Meeting counts on Home, Meetings and Team activity use the kept events only |
| Audit | Excluded events are logged with the rule that excluded them (Step 1 to 4). Not shown to the seller |

Test: create one event each for cancelled, private, focus time, internal-only and external. Only the external event appears in counts and the meeting list. Each exclusion appears in the audit log with its rule.
