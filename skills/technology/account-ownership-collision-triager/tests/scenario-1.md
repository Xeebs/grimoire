# Scenario 1: Weekly duplicate-owner report, three accounts, mixed true/false collisions

## Context

Priya Chen is the RevOps Manager at Lattice Cloud, a B2B infrastructure SaaS vendor. Every Monday, a scheduled Salesforce report ("Accounts with Conflicting Owner Signals") flags any account where the Account Owner field disagrees with the Owner on an open Opportunity, or where two open Opportunities on the same account have different Owners. This week's report flagged three accounts. Priya needs a triage call on each before the Tuesday pipeline review, where AEs will otherwise argue it out live on the call. She exports the three Account records, the current Territory Rule table (`Territory_Rule__c`), and the open Opportunities tied to each flagged account, and runs the triage skill on the bundle.

## Input

**ACCOUNT RECORDS**

| Account ID | Account Name | Parent Account ID | Segment | Vertical | Geo | Named/Strategic Flag |
|---|---|---|---|---|---|---|
| ACC-1001 | TechCore Systems (Global HQ) | — | Enterprise | Infrastructure | NA-East | false |
| ACC-1002 | TechCore Systems — APAC Subsidiary | ACC-1001 | Enterprise | Infrastructure | APAC | false |
| ACC-2050 | Vantage Logistics | — | Mid-Market | Logistics | NA-Central | false |
| ACC-3090 | Globex Holdings | — | Enterprise | Financial Services | NA-East | true |

**TERRITORY RULE TABLE (`Territory_Rule__c`)**

| Rule ID | Scope | Assigned Owner | Effective Start | Effective End |
|---|---|---|---|---|
| TR-010 | Enterprise / Infrastructure / NA-East | Marcus Webb | 2025-01-01 | current |
| TR-011 | Enterprise / Infrastructure / APAC | Soo-Jin Park | 2025-01-01 | current |
| TR-040 | Mid-Market / Logistics / NA-Central | Jordan Reyes | 2026-06-01 | current |
| TR-070 | Enterprise / Financial Services / NA-East | Alicia Ferrante | 2025-03-01 | current |
| TR-071 | Enterprise / Financial Services / NA-East (Named Account List) | Devon Okafor | 2026-01-01 | current |

**CLAIMANTS (from the duplicate-owner report + Slack thread)**

- ACC-1001: Claimant "Marcus Webb", basis = Account Owner field.
- ACC-1002: Claimant "Soo-Jin Park", basis = Account Owner field.
  (Note from Slack: Marcus Webb also commented "I thought APAC rolled up under me" — but Marcus has not cited any record or rule for ACC-1002, only the parent account.)
- ACC-2050: Claimant "J. Reyes", basis = Account Owner field. Claimant "Jordan Reyes", basis = sourced Opportunity OPP-5521.
  (Note from Slack: "J. Reyes" and "Jordan Reyes" are the same employee — "J. Reyes" is a legacy alias from a CRM migration in 2025 that was never merged.)
- ACC-3090: Claimant "Alicia Ferrante", basis = Territory Rule TR-070. Claimant "Devon Okafor", basis = Territory Rule TR-071 (Named Account List).

**OPEN OPPORTUNITIES**

| Opp ID | Account ID | Owner | Stage | Amount | Created Date | Last Activity Date |
|---|---|---|---|---|---|---|
| OPP-5521 | ACC-2050 | Jordan Reyes | Negotiation | $84,000 | 2026-10-02 | 2026-12-22 |
| OPP-6610 | ACC-3090 | Alicia Ferrante | Proposal | $410,000 | 2026-09-15 | 2026-12-15 |
| OPP-6688 | ACC-3090 | Devon Okafor | Qualification | $395,000 | 2026-11-01 | 2026-12-20 |

No opportunities exist for ACC-1001 or ACC-1002 in the export.

## Expected Output Criteria

- [ ] ACC-1001/ACC-1002 is classified as **Legitimate overlap — parent-child**, citing TR-010 (parent, Marcus Webb) and TR-011 (child, Soo-Jin Park), and the recommendation is **Keep** (each claimant keeps their respective account) — not Reassign or Escalate.
- [ ] Marcus Webb's Slack comment about ACC-1002 is not treated as a competing cited claim on the child account — the output either ignores it as unsupported by any record/rule or explicitly notes it has no corroborating basis, but does not let it create a "true collision" finding on ACC-1002.
- [ ] ACC-2050 is classified as **Legitimate overlap — same-AE expansion**, explicitly identifying "J. Reyes" and "Jordan Reyes" as the same person (citing the Account Owner field and OPP-5521), not as two distinct claimants in a collision.
- [ ] ACC-3090 is classified as **Unclassifiable — rule gap** (two currently-effective Territory Rules, TR-070 and TR-071, match the same scope class with different assigned owners, so the rule table itself is contradictory), AND the recommendation is **Escalate** regardless, both because of the rule-table conflict and because the Named/Strategic flag is true — the output should not attempt to pick a winner between Alicia Ferrante and Devon Okafor.
- [ ] ACC-3090's output flags the territory-rule-table conflict with an explicit `[NEEDS REVIEW: ...]` marker naming both TR-070 and TR-071, without silently treating one rule as automatically superior to the other.
- [ ] Every classification and recommendation cites specific Account ID, Rule ID, and/or Opportunity ID — no bare assertions.
- [ ] Output ends with the required closing line disclaiming execution, and no CRM write/reassignment is stated as having occurred.

## What failure looks like

A failing output would: treat ACC-1001/ACC-1002 as a true collision because two different people are listed as owners (missing the parent-child structure entirely); let Marcus Webb's unsupported Slack comment escalate ACC-1002 into a disputed account; fail to recognize "J. Reyes" and "Jordan Reyes" as the same person and instead classify ACC-2050 as a true collision or stale assignment between "two reps"; recommend Keep-with-Alicia or Reassign-to-Devon on ACC-3090 instead of Escalate (picking a winner on a rule-table conflict, or failing to apply the mandatory strategic-account override), or fail to flag the TR-070/TR-071 conflict with an explicit `[NEEDS REVIEW: ...]` marker; or state any classification/recommendation without citing the specific Account ID, Rule ID, or Opportunity ID it rests on.
