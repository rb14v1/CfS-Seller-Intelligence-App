# Access rules

Confirmed 16 Nov 2026. Applies to every screen, flow and the Meeting Brief agent. Access is enforced in the source systems under the signed-in user's permissions. Screens and the agent only display what the source returns.

## Sign-in

| Item | Rule |
|---|---|
| Method | Single sign-on, Microsoft Entra ID |
| Per user | Each integration uses the signed-in user's own token. No shared service account reads user data |
| Failure | If a token is missing or expired, the integration shows "Reconnect" and returns no records |

## Roles

| Role | Dynamics 365 Sales records | Outlook and Teams | Team activity section |
|---|---|---|---|
| Seller | Own accounts and opportunities | Own only | No |
| Manager | Own and team records (direct reports) | Own only | Yes, team scope |
| CCO | All records | Own only | Yes, all scope |
| DCO | All records | Own only | Yes, all scope |
| Admin | All records | Own only | Yes, all scope |
| Sector lead | Own sector's records (sector map) | Own only | No |

Outlook and Teams are always personal. Even Admin cannot read another user's mailbox or chats through this app.

## Dynamics 365 Sales

| Object | Returned to a Seller when |
|---|---|
| Account | Account Owner equals the user |
| Opportunity | Opportunity Owner (Responsible field) equals the user |
| Contact | Linked to an account the user can access |
| Activity and task | Regarding an account or opportunity the user can access, or owned by the user |
| Contract (Sirion) | The contract's account is an account the user owns in Dynamics 365 |
| Delivery (Kantata) | The delivery's account is an account the user owns in Dynamics 365 |

Manager: the same rule, with the owner set to the user and their direct reports. Team membership comes from the Manager field on the user record in Dynamics 365.

CCO, DCO, Admin: no owner filter.

## LinkedIn Sales Navigator

| Rule | Detail |
|---|---|
| Linked data only | Returned only for contacts the user can access in Dynamics 365 |
| Fields | Only those in the signed LinkedIn specification (step 3.7) |
| DPIA gate | No data returned until the DPIA is signed (step 3.8). Contract signed and integration live do not replace the DPIA |
| Storage | Shown inside the brief only (plan 6.2) |

## Market intelligence

| Rule | Detail |
|---|---|
| Linked data only | News is linked to accounts and contacts the user can access |
| Sources | Approved sources only, named by Commercial Operations |

## Team activity section

Shown to Manager, CCO, DCO and Admin only. Each figure uses the same scope as the role.

| Figure | Source | Scope |
|---|---|---|
| Customer meetings booked, next 7 days (customer and topic) | Calendar, matched to Account | Team or all |
| Contracts at risk (30 days or less) | Account contract end date | Team or all |
| Renewals in 90 days | Account contract end date | Team or all |
| Open pipeline exceptions and value | Opportunity rules | Team or all |
| Field changes, last 14 days | Audit history | Team or all |
| Insights | Derived from the figures above | Same as the figures |

Insights are generated from these sources only. Each shows its basis. A leader acts on them. The app does not change records.

## Test requirements

| Ref | Test |
|---|---|
| AC-01 | Seller sees only own accounts and opportunities. Another seller's record returns no result |
| AC-02 | Manager sees team accounts. Records of a seller outside the team return no result |
| AC-03 | CCO, DCO and Admin see all accounts and opportunities |
| AC-04 | No user sees another user's Outlook or Teams items, including Admin |
| AC-05 | Sirion and Kantata data for an account returns only when the user owns that account |
| AC-06 | LinkedIn data returns for the user's own contacts only, and returns nothing before DPIA sign-off |
| AC-07 | Team activity section is hidden from Seller |
| AC-08 | Meeting Brief agent returns no record the signed-in user cannot access |
| AC-09 | A revoked or expired SSO session returns no records |

## Open items

| Ref | Item | Owner |
|---|---|---|
| AR-01 | Confirm team membership source (Manager field on user record) | CRM administrator |
| AR-02 | Confirm the security role matrix for Manager, CCO, DCO and Admin (step B6) | Security lead |
| AR-03 | Confirm SSO for Sirion, Kantata and Market intelligence sources | Integration owners |
| AR-04 | DPIA sign-off before LinkedIn data is returned | Data protection lead |

## Sector rules

Sectors: Private Sector, Financial Services, Ireland Public Sector, UK Public Sector (06_test/sector_map.csv).

| Rule | Private and Financial Services | Ireland and UK Public Sector |
|---|---|---|
| Renewal reminders | 90, 60, 30 days | 180, 120, 60 days (proposed, sponsor approval) |
| Currency | EUR (contracting) | Ireland EUR, UK GBP |
| Compliance gate | Not required (Private), third-party review (FS) | Procurement check before award |
| Route to market | Direct negotiation, vendor framework | Framework call-off, tender |
| Sector lead access | Own sector records only | Own sector records only |

