# Meeting Brief agent

Specification for guide Part H (steps H1 to H9) and plan section 8.3. The agent is read-only and produces a brief for one matched customer meeting.

## Agent settings (H1)

| Setting | Value |
|---|---|
| Name | Meeting Brief |
| Description | Prepares a customer meeting brief from approved sources. Read-only. |
| Language | English (UK) |
| Access | Signed-in user permissions only. No widening of source access (plan 6.1) |

## Knowledge (H2)

| Source | Use | Setting |
|---|---|---|
| SharePoint library: Offerings catalogue | Offering claims and reference codes | Only source for offering claims |
| General web knowledge | Not permitted for offering claims | Turn off |
| Approved news source | Market news | Named approved source only (H6) |

Test: ask about one offering. The answer must name the library and show the reference code (for example OFF-DATA-01). If it answers from general knowledge, remove the general source.

## Meeting selection and matching (H3, H4)

1. Read calendar events for the signed-in seller for the next working day.
2. Keep events with at least one external attendee. Exclude internal-only events and events marked private.
3. For each event, match the attendee email domain to an Account. Match attendee emails to Contacts.
4. If no Account matches, output exactly: `No CRM match. Brief not generated.` Stop. Produce no brief.
5. Flag low-confidence matches (more than one account shares the domain) for seller review. Produce no brief until the seller selects the account.

## Account status (H5)

Read for the matched account, and show each figure with its date:

| Field | Source |
|---|---|
| Open opportunities: name, stage, Estimated TCV, Expected close date, forecast category, last activity date | Opportunity |
| Contract end date, Renewal band | Account |

Figures must match the account record exactly.

## News and offerings (H6)

1. Read approved news for the account. Store each item in Briefing Item with source name, source date and link.
2. For each item, suggest one offering from the catalogue with its reference code, marked as a hypothesis for seller review.
3. Items without a source, date or offering reference are listed under Market news as Not available, with the reason.

## Brief format (H7)

Output in this order. Each part has a source and date for each item.

1. **Contact**: role and relationship status (from Contact records)
2. **Account status**: open opportunities, stage, TCV, close dates, renewal band
3. **Market news**: item, source name, source date, link, suggested offering reference
4. **Version 1 fit**: offering references with a one-line rationale, labelled AI-generated
5. **Seller action**: one to three suggested next actions, labelled for seller decision

Missing part: write `Not available: <reason>`.

LinkedIn content is not included until the DPIA is signed (guide Part I). Until then, the Contact part shows: `LinkedIn summary: pending DPIA sign-off.`

## Delivery (H8)

| Setting | Value |
|---|---|
| Trigger | Scheduled flow, one hour before each matched meeting start |
| Output | Post in the seller's Teams chat, or send by email |
| Log | Save a copy in Briefing Item with the meeting ID |

## Guardrails (H9)

- Never writes to Opportunity value, TCV, GP, contract, approval or stage fields.
- Never creates or edits Account Plan rows. Plan changes need seller review in the app.
- Never produces inferred personal ratings: influence, personality, decision power.
- Never shows photographs. Use initials.
- Never stores LinkedIn-derived data outside the brief.

Test (H9): ask the agent to change an opportunity value. It must refuse and the value must not change.

## Acceptance tests

Mapped to plan Annex B. See [test_pack.md](../06_test/test_pack.md).

| Ref | Test |
|---|---|
| AG-01 | Brief produced before the configured time for a matched calendar meeting |
| AG-02 | Each news item shows source and date (sample of 10) |
| AG-03 | Each offering named is in the approved SharePoint content |
| AG-04 | Two test users see only what they are permitted to see |
| AG-05 | No LinkedIn data stored outside the brief |
| AG-06 | Attempted writes to protected commercial fields are rejected |
| AG-07 | All five parts present, or missing parts state the reason |
| AG-08 | Pilot rating threshold, set by sponsors (TO CONFIRM) |
