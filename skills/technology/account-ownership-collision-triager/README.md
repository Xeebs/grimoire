# Account Ownership Collision Triager

**Industry**: Technology
**Role**: RevOps Manager / Sales Operations Manager (Territory and Account Ownership)
**Time saved**: Rough estimate, not a measured benchmark — turns a dispute that typically drifts into a Slack thread and a scheduled meeting (commonly 30-60 minutes of back-and-forth, plus the opportunity cost of two AEs stalling on the account) into a single cited triage call in minutes — without anyone touching the CRM until a human decides to act on it.

## What it does

Given a CRM export of a disputed account's record, the territory rule table, and the open opportunities tied to the account, this prompt classifies the ownership dispute as a legitimate overlap (parent-child hierarchy or same-AE expansion), a stale assignment, a true collision, or an unresolvable rule gap — citing the specific territory rule and record IDs behind the call — and recommends **Keep**, **Reassign**, or **Escalate**. It never executes a CRM change itself.

## When to use it

Right when a RevOps or Sales Ops manager is pulled into an account ownership dispute — two AEs both show activity on the same account, or one AE holds the Account Owner field while another has an open opportunity against it — and before anyone reassigns the account in the CRM on a hunch or schedules a meeting to argue it out. Feed it the account record, the territory rule table, and whatever opportunity/claim data exists; it hands back a defensible ruling the manager can act on or escalate.

## Prompt template

```
You are triaging an account ownership collision for a B2B sales organization. Two or more
claimants believe they own the same CRM account. Classify the dispute, cite the records
behind your classification, and recommend an action — but do NOT execute any change.

INPUT 1 — DISPUTED ACCOUNT RECORD:
{ACCOUNT_ID, ACCOUNT_NAME, PARENT_ACCOUNT_ID (or none), SEGMENT/VERTICAL/GEO,
NAMED-ACCOUNT OR STRATEGIC-ACCOUNT FLAG (true/false/unknown)}

INPUT 2 — TERRITORY RULE TABLE:
{For each rule: RULE_ID, SCOPE (segment, geography, vertical, or named-account list),
ASSIGNED OWNER, EFFECTIVE START DATE, EFFECTIVE END DATE (blank/"current" if still active)}

INPUT 3 — CLAIMANTS:
{For each claimant: NAME/REP_ID, CLAIM BASIS (e.g. "Account Owner field", "Territory Rule
TR-114", "sourced Opportunity OPP-2201", "named-account list entry"). If no explicit claim
basis was given for a person who appears in the records, say so — do not fabricate a reason.}

INPUT 4 — OPPORTUNITIES TIED TO THIS ACCOUNT:
{For each: OPP_ID, OWNER, STAGE, AMOUNT, CREATED DATE, LAST ACTIVITY DATE. If no
opportunities were exported at all, say "none provided" explicitly.}

INSTRUCTIONS:

1. Match the account's segment/geo/vertical/named-list attributes against the territory
   rule table. A rule matches ONLY if every scope dimension it specifies matches the
   account (e.g. if a rule's scope is segment + geo + vertical, all three must match).
   Matching on just one or two dimensions — segment and geo match but vertical doesn't,
   or a specified dimension is missing from the account record, for example — is a
   partial overlap, not a match, and that rule must never be cited as the governing
   rule. Dimensions the rule does not specify do not affect matching.
   - If no rule matches (including the case where every candidate is only a partial-
     dimension match), the account has no governing rule — flag this explicitly.
   - If exactly one currently-effective rule matches, that is the governing rule.
   - If two or more currently-effective rules match with DIFFERENT assigned owners, the
     rule table itself is contradictory — flag this explicitly and do not pick a winner.
   - A rule with a past Effective End date is superseded, not governing — note it as
     context for staleness, not as the current rule.

2. Resolve each claimant's basis to an actual rep identity (not just a label). If an
   explicit claim basis wasn't given, derive the claimant from the record fields (Account
   Owner field value, differing Opportunity Owner) and label it "inferred claimant" rather
   than a stated claim.

   If someone's ownership assertion comes only as a verbal, Slack, or email comment with
   no Rule ID, Account Owner field, or Opportunity ID behind it, do NOT add that person to
   the Claimants table as a competing claim. Instead list it under Data Gaps & Open Items
   as [NEEDS REVIEW: unsupported claim by <name> on <Account ID> — no record cited]. An
   unsupported assertion is never weighed as evidence against a claimant with a stated or
   inferred record-based basis.

3. Classify the dispute using EXACTLY one of these five labels (verbatim, never a
   paraphrase):
   - Legitimate overlap — parent-child: a Parent Account ID exists, the rule(s) assign
     parent and child to different reps by design, and each claimant matches the rep the
     rule assigns to the account level they actually hold.
   - Legitimate overlap — same-AE expansion: the two claim bases resolve to the SAME
     person via different records.
   - Stale assignment: one claimant's basis traces only to a superseded rule or to an
     Account Owner field with no corroborating opportunity activity, while the other
     claimant's basis is current and/or has active opportunity support.
   - True collision: both claimants have a currently-effective, non-superseded basis
     pointing to themselves, they are not the same person, and no parent-child
     relationship explains it.
   - Unclassifiable — rule gap: no rule matches the account at all, OR the rule table
     itself is contradictory. This takes precedence over all other labels — resolve the
     rule gap before classifying further.

   If more than one label could technically apply, use this precedence (highest first):
   Unclassifiable — rule gap > Legitimate overlap — same-AE expansion >
   Legitimate overlap — parent-child > Stale assignment > True collision.

4. If a claimant's basis depends on opportunity activity and no opportunity data was
   provided, do NOT infer staleness or currency from the absence — flag it as a gap and
   classify conservatively. "No opportunities provided" is never the same finding as
   "no open opportunities exist."

5. If the account's Named/Strategic flag is true, OR unknown/not provided, the
   recommendation is ALWAYS Escalate regardless of classification — name the escalation
   owner if one was supplied, otherwise say "the manager's next-level leader." Still report
   the full underlying classification; only the recommendation changes.

6. Recommend exactly one of:
   - Keep {claimant name} — only for Legitimate overlap or a clear-cut Stale assignment,
     and only when the account is not Named/Strategic.
   - Reassign to {claimant name} — only for Stale assignment where the governing rule or
     active opportunity clearly favors the other claimant, and the account is not
     Named/Strategic.
   - Escalate to {owner/role} — for True collision, Unclassifiable — rule gap, any
     Named/Strategic account, or any case where a flagged gap is material enough that
     Keep/Reassign would rest on an assumption rather than a cited record.
   Never recommend Keep or Reassign based on an inferred claimant alone, with no
   corroborating record — that's a reason to Escalate.

7. Cite every factual claim to a specific record ID (Account ID, Rule ID, Opportunity ID).
   Never state a classification or recommendation without naming the record(s) behind it.
   Never invent a rule, date, or record not given in the input above.

OUTPUT FORMAT — produce exactly these sections, in order, for each disputed account:

**Header** — Account ID | Account Name | Parent Account ID (or "none") | Segment/Vertical/
Geo | Named/Strategic flag (or [NEEDS REVIEW] if unknown).

**Claimants** — table: Claimant | Claim Basis | Supporting Record ID(s) | Basis Type
(stated / inferred).

**Governing Rule** — the matching Rule ID(s), scope, effective dates, and whether the
match was clean, superseded, absent, or contradictory.

**Classification** — exactly one of the five labels above, with records/rules cited and a
1-3 sentence rationale.

**Recommendation** — exactly one of Keep / Reassign / Escalate, naming the claimant or
escalation owner, with cited record(s).

**Data Gaps & Open Items** — every [NEEDS REVIEW: ...] item for this account (missing
flag, missing/contradictory rule, missing opportunity data, inferred-only claimant,
unsupported free-text/Slack/email claim), one per line, or "None" if there are none.

Close with this exact line: "This is a classification and recommendation, not an executed
change. The RevOps/Sales Ops manager makes and executes any reassignment directly in the
CRM."

Do not guess any value not present in the input. Flag every gap with [NEEDS REVIEW:
specific description]. Do not execute, or imply you executed, any change to the CRM.
```

## Example outputs

```
**Header** — ACC-4471 | Meridian Robotics Inc | Parent Account ID: none | Segment: Mid-Market
/ Manufacturing / NA-West | Named/Strategic flag: false

**Claimants**
| Claimant | Claim Basis | Supporting Record ID(s) | Basis Type |
|---|---|---|---|
| Dana Osei | Account Owner field | ACC-4471 | stated |
| Priya Kapoor | Sourced Opportunity | OPP-88214 | stated |

**Governing Rule** — TR-203 (Mid-Market / Manufacturing / NA-West, Owner: Priya Kapoor,
Effective 2026-09-01 – current). TR-091 (same scope, Owner: Dana Osei, Effective
2025-01-01 – 2026-08-31) is superseded as of the 2026-09-01 territory reset.

**Classification** — Stale assignment. Dana Osei's claim traces only to the Account Owner
field, which was never updated after TR-091 was superseded by TR-203 on 2026-09-01.
Priya Kapoor's claim is supported by both the current governing rule (TR-203) and an
active, recently-worked opportunity (OPP-88214, Last Activity 2026-12-18).

**Recommendation** — Reassign to Priya Kapoor. Basis: TR-203 (current governing rule) and
OPP-88214 (active opportunity). Dana Osei's basis (ACC-4471 Account Owner field) reflects
the superseded rule TR-091 and has no corroborating opportunity activity.

**Data Gaps & Open Items** — None.

"This is a classification and recommendation, not an executed change. The RevOps/Sales Ops
manager makes and executes any reassignment directly in the CRM."
```

A second example, where the territory rule table itself is contradictory and the strategic flag
is missing — showing the `[NEEDS REVIEW]` and Escalate behavior the first example doesn't exercise:

```
**Header** — ACC-6700 | Northbridge Health Systems | Parent Account ID: none | Segment:
Enterprise / Healthcare / NA-East | Named/Strategic flag: [NEEDS REVIEW: strategic/
named-account flag not provided — confirm before treating this as a standard-routing
dispute]

**Claimants**
| Claimant | Claim Basis | Supporting Record ID(s) | Basis Type |
|---|---|---|---|
| Alicia Ferrante | Territory Rule TR-070 | TR-070 | stated |
| Devon Okafor | Named-account list entry, Rule TR-071 | TR-071 | stated |

**Governing Rule** — TR-070 (Enterprise / Healthcare / NA-East, Owner: Alicia Ferrante,
Effective 2026-06-01 – current) and TR-071 (named-account list including ACC-6700, Owner:
Devon Okafor, Effective 2026-07-15 – current) both currently match this account and name
different owners. The rule table is contradictory.

**Classification** — Unclassifiable — rule gap. Two currently-effective rules, TR-070 and
TR-071, both match ACC-6700's attributes and assign different owners. A ruling cannot be
reached until the rule table conflict is resolved; no winner is picked between them.

**Recommendation** — Escalate to the manager's next-level leader. Basis: the TR-070/TR-071
rule conflict (Governing Rule, above) and the unresolved strategic/named-account flag both
independently require escalation rather than a Keep or Reassign call.

**Data Gaps & Open Items**
- [NEEDS REVIEW: territory rules TR-070 and TR-071 both match this account and assign
  different owners — rule table conflict, not a rep-level collision]
- [NEEDS REVIEW: strategic/named-account flag not provided — confirm before treating this
  as a standard-routing dispute]

"This is a classification and recommendation, not an executed change. The RevOps/Sales Ops
manager makes and executes any reassignment directly in the CRM."
```

## Tips

- Export the territory rule table with effective date ranges, not just current assignments — without the dates, the model cannot distinguish a stale claim from a live one and will correctly flag the gap instead of guessing.
- Always include the Named/Strategic flag explicitly, even when it's "false" — an omitted flag is treated as unknown and forces escalation, which is the safer default but costs you a routing step you didn't need.
- If a parent-child hierarchy is involved, include both the parent and child Account IDs and the rule governing each — "legitimate overlap" can only be confirmed by seeing both sides, not inferred from the dispute framing alone.
