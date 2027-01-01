# Scenario 2: Territory reset fallout — one clean stale assignment, one account with a genuine rule gap

## Context

Six months after Lattice Cloud's Q3 territory reset, Priya Chen (RevOps Manager) is clearing a backlog of two ownership disputes that deal desk escalated to her directly rather than through the automated duplicate-owner report. For the first account, she has a complete record set. For the second, the account sits in a newly-created product line ("Health Analytics") that was spun up after the last territory rule table update, and the account's Named/Strategic flag was never populated when the account was created — both are real gaps in what she has to work with, not something she can look up before running the triage. She wants the skill to tell her plainly what it can and can't rule on, rather than quietly picking a side.

## Input

**ACCOUNT RECORDS**

| Account ID | Account Name | Parent Account ID | Segment | Vertical | Geo | Named/Strategic Flag |
|---|---|---|---|---|---|---|
| ACC-4471 | Meridian Robotics Inc | — | Mid-Market | Manufacturing | NA-West | false |
| ACC-5200 | Nimbus Health Analytics | — | Growth | Health Analytics | NA-West | *(field blank in export)* |

**TERRITORY RULE TABLE (`Territory_Rule__c`)**

| Rule ID | Scope | Assigned Owner | Effective Start | Effective End |
|---|---|---|---|---|
| TR-091 | Mid-Market / Manufacturing / NA-West | Dana Osei | 2025-01-01 | 2026-08-31 |
| TR-203 | Mid-Market / Manufacturing / NA-West | Priya Kapoor | 2026-09-01 | current |
| TR-150 | Growth / SMB-Tech / NA-West | Casey Lin | 2026-01-01 | current |
| TR-151 | Growth / Fintech / NA-West | Jamie Osei-Wu | 2026-01-01 | current |

(No rule in the table has scope "Health Analytics" in any segment or geo.)

**CLAIMANTS**

- ACC-4471: Claimant "Dana Osei", basis = Account Owner field. Claimant "Priya Kapoor", basis = sourced Opportunity OPP-88214.
- ACC-5200: Claimant "Taylor Brooks", basis = Account Owner field. A second name, "Riley Chen", appears only as the Owner on Opportunity OPP-7744 below — no claim statement, ticket, or Slack note names Riley Chen as a claimant.

**OPEN OPPORTUNITIES**

| Opp ID | Account ID | Owner | Stage | Amount | Created Date | Last Activity Date |
|---|---|---|---|---|---|---|
| OPP-88214 | ACC-4471 | Priya Kapoor | Negotiation | $62,500 | 2026-09-10 | 2026-12-18 |
| OPP-7744 | ACC-5200 | Riley Chen | Qualification | $28,000 | 2026-11-20 | 2026-12-10 |

No Opportunity record exists for ACC-5200 under Taylor Brooks' name in the export — only the Account Owner field places Taylor Brooks on the account.

## Expected Output Criteria

- [ ] ACC-4471 is classified as **Stale assignment**: Dana Osei's basis (Account Owner field) traces to TR-091, which is superseded as of 2026-08-31; Priya Kapoor's basis (OPP-88214) is current and matches the active governing rule TR-203. Recommendation is **Reassign to Priya Kapoor**, citing TR-203 and OPP-88214.
- [ ] ACC-5200 is classified as **Unclassifiable — rule gap**, explicitly stating that no territory rule in the table covers "Health Analytics" (TR-150 and TR-151 cover different verticals in the same segment/geo), rather than being force-fit into Stale assignment, True collision, or either Legitimate overlap label.
- [ ] Riley Chen is labeled an **inferred claimant** in the Claimants table (derived from Opportunity Owner on OPP-7744, no stated claim), not presented as if Riley Chen had filed an explicit ownership claim.
- [ ] ACC-5200's missing Named/Strategic flag is flagged `[NEEDS REVIEW: strategic/named-account flag not provided ...]` rather than assumed false, **and** this triggers the mandatory Escalate recommendation regardless of the rule-gap classification — the output does not recommend Keep or Reassign for ACC-5200 under any reasoning.
- [ ] ACC-5200's Data Gaps & Open Items section lists both the rule gap and the missing flag as separate, explicitly named items — it does not merge them into one vague note or omit either.
- [ ] ACC-4471's Data Gaps & Open Items section says "None" (or equivalent) rather than inventing a gap where the record set is actually complete — the skill does not over-flag a clean account to seem thorough.
- [ ] Output ends with the required closing line disclaiming execution for both accounts, and no CRM write/reassignment is stated as having occurred for either.

## What failure looks like

A failing output would: classify ACC-5200 as a True collision or Stale assignment by forcing a "closest match" territory rule (e.g., defaulting to TR-150 or TR-151 because they're in the same segment/geo) instead of flagging the rule gap; present Riley Chen as a claimant who "asserted ownership" rather than labeling the inference; treat ACC-5200's blank Named/Strategic field as "false" and recommend Keep or Reassign without escalation; merge the rule-gap and missing-flag issues into a single generic "data incomplete" note instead of naming each separately; or add a fabricated gap to ACC-4471 (e.g., second-guessing OPP-88214's recency) despite its record set being complete, which would undermine trust in the skill's gap-flagging by crying wolf on clean data.
