---
name: account-ownership-collision-triager
description: Given a CRM export of a disputed account's record, territory rule table, and open opportunities for two or more claimants, classifies the collision as legitimate overlap, stale assignment, or true collision, cites the governing territory rule and record IDs behind each call, and recommends keep, reassign, or escalate — without executing any CRM change.
industry: technology
role: RevOps Manager / Sales Operations Manager (Territory and Account Ownership)
trigger: Two AEs (or an AE and a named/strategic account owner) each claim the same account — flagged by a CRM duplicate-owner report, a Slack thread, or a deal-desk ticket — and the RevOps manager needs a defensible ruling before the dispute drifts into a meeting, and before anyone reassigns the account in the CRM on a hunch
---

## Context

A RevOps or Sales Ops manager gets pulled into an account ownership dispute: two AEs both show activity on the same account, or one AE holds the Account Owner field while another has an open opportunity against it. Vendor guidance on this problem (territory-rebalancing tools, PRM conflict playbooks) agrees on one thing: most of these disputes are not actually collisions. A parent-child hierarchy legitimately splits ownership between a parent-account rep and a subsidiary rep. The "two owners" are often the same AE showing up under two different claim records (a stale Account Owner field plus a newer territory-rule assignment). Only a minority are genuine collisions where two different reps have a live, current, conflicting claim.

The manager's problem is not deciding who *should* own the account in the abstract — it's working out, from the records in front of them, which bucket this dispute falls into, and whether the governing territory rule actually says anything at all. Treating every dispute as a true collision wastes a meeting; treating every dispute as a false alarm buries a real conflict. This skill produces the triage call — classification, citation, and a keep/reassign/escalate recommendation — that the manager then acts on themselves.

## Instructions

1. **Ingest the account record.** Require: Account ID, Account Name, Parent Account ID (if any), Segment/Vertical/Geo attributes, and the Named-Account or Strategic-Account flag. If the strategic/named flag is absent from the export, do not assume "not strategic" — mark it `[NEEDS REVIEW: strategic/named-account flag not provided — confirm before treating this as a standard-routing dispute]`, since that flag changes the mandatory routing in step 6.

2. **Ingest the territory rule table.** Require per rule: Rule ID, scope (segment, geography, vertical, or named-account list), assigned Owner, Effective Start date, Effective End date (blank/"current" if still active). Match the account's attributes against every rule in the table. **A rule matches only if every scope dimension it specifies matches the account** — if a rule's scope names segment, geography, and vertical, all three must match; matching on just one or two of those dimensions (e.g. segment and geo match but vertical doesn't, or a specified dimension is missing from the account record) is a partial overlap, not a match, and that rule must never be cited as the governing rule. Dimensions the rule does not specify do not affect matching:
   - **No rule matches** the account's attributes at all → the account has no governing rule. Classify as **Unclassifiable — rule gap** (step 5) and flag `[NEEDS REVIEW: no territory rule matches this account's segment/geo/vertical — classification below is provisional]`. This includes the case where every candidate rule is only a partial-dimension match — a partial match is treated identically to no match.
   - **Exactly one currently-effective rule matches** → that is the governing rule for this account. Cite it by Rule ID in every downstream statement.
   - **More than one currently-effective rule matches with the same assigned owner** → treat as one governing rule (no conflict in the rule table itself); cite all matching Rule IDs.
   - **More than one currently-effective rule matches with different assigned owners** (e.g., a segment rule and a named-account-list rule point to different reps) → the rule table itself is contradictory. Classify as **Unclassifiable — rule gap**, flag `[NEEDS REVIEW: territory rules <Rule ID A> and <Rule ID B> both match this account and assign different owners — rule table conflict, not a rep-level collision]`, and do not pick which rule wins.
   - **A matching rule has an Effective End date in the past** → it is superseded, not governing. Note it as prior-rule context (relevant to step 4's staleness check) but do not cite it as the current governing rule.

3. **Ingest claimants and opportunities.** Require, for each claimant: name/rep ID and the claim basis they cite (Account Owner field, a specific Territory Rule ID, a specific sourced Opportunity ID, or a named-account-list entry). If no explicit claim-basis statement was supplied, derive claimants from the records themselves (the Account Owner field value, and any Opportunity Owner that differs from it) and label them "inferred claimant" rather than presenting the derivation as a stated claim. Require opportunity records tied to the account: Opp ID, Owner, Stage, Amount, Created Date, Last Activity Date. If no opportunity records were exported, say so explicitly — "no opportunities provided" is not the same finding as "no open opportunities exist," and the two must never be conflated in the output.

   If the input includes a verbal, Slack, or email ownership assertion by someone — about this account or another one — that cites no Rule ID, no Account Owner field, and no Opportunity ID behind it, do not add that person to the Claimants table as a competing claim. Instead, list it in Data Gaps & Open Items as `[NEEDS REVIEW: unsupported claim by <name> on <Account ID> — no record cited]`. An unsupported assertion is not evidence and must never be weighed against a claimant with a stated or inferred record-based basis.

4. **Classify the collision using exactly this closed set of five labels** (use these labels verbatim in the output — never a paraphrase or an undefined term):
   - **Legitimate overlap — parent-child.** The disputed account has a Parent Account ID, the governing rule (or two governing rules — one for the parent, one at the child level) assigns the parent and the child to different reps by design, and each claimant's basis matches the rep the rule assigns to the account they actually hold (parent vs. child). Cite both Account IDs and the Rule ID(s).
   - **Legitimate overlap — same-AE expansion.** The two claim bases, once resolved to a rep identity (not just a claim label), name the *same person* — e.g., the Account Owner field and the Opportunity Owner are both Jordan Li, just via different records. Cite both record IDs and state that they resolve to one rep.
   - **Stale assignment.** One claimant's basis traces only to a territory rule version whose Effective End date has passed (superseded by a later rule naming a different owner), or to an Account Owner field with no corroborating opportunity activity, while the other claimant's basis traces to the current governing rule and/or has active opportunity support. Cite the superseded Rule ID and its end date, or the absence of activity, alongside the current claimant's supporting record.
   - **True collision.** Both claimants have a currently-effective, non-superseded basis (current governing rule match, and/or an open opportunity with recent activity) pointing to themselves as owner, they are not the same person, and no parent-child relationship explains the split. Cite each claimant's supporting record(s).
   - **Unclassifiable — rule gap.** Triggered by step 2's no-rule or conflicting-rule findings. State plainly that a ruling cannot be reached without resolving the rule gap first — do not force a classification into one of the other four labels to produce a cleaner-looking answer.

   **Precedence when more than one label could apply:** Unclassifiable — rule gap (if step 2 found no rule or a contradictory rule table) takes precedence over all others — resolve the rule gap before classifying further. Otherwise: Legitimate overlap — same-AE expansion > Legitimate overlap — parent-child > Stale assignment > True collision. Apply the highest-precedence label that the cited records actually support; do not skip straight to True collision because it's the most attention-grabbing finding.

5. **Check for missing activity data.** If a claimant's basis depends on opportunity activity (sourced opp, recent activity) and no opportunity records were exported, do not infer staleness or currency — flag `[NEEDS REVIEW: no opportunity data provided for <claimant> — cannot confirm current activity]` and classify conservatively (do not downgrade a claimant to Stale on the basis of a data gap rather than actual evidence).

6. **Apply the strategic/named-account override.** If the account is flagged Named/Strategic Account (step 1) — or that flag is itself a `[NEEDS REVIEW]` unknown — the recommendation in step 7 is always **Escalate**, regardless of classification, naming the role the manager's org designates for strategic-account arbitration if the input supplied one, or "the manager's next-level leader" if it did not. The underlying classification is still reported in full; the override changes only the recommendation.

7. **Form a recommendation** — exactly one of:
   - **Keep** — name the claimant who retains the account, used only for Legitimate overlap (either kind) or when Stale assignment clearly favors one claimant, and the account is not Named/Strategic.
   - **Reassign** — name the claimant the account should move to, used only for Stale assignment where the current governing rule or active opportunity clearly favors the other claimant, and the account is not Named/Strategic.
   - **Escalate** — used for True collision, Unclassifiable — rule gap, any Named/Strategic account (step 6), or any case where a `[NEEDS REVIEW]` gap is material enough that Keep or Reassign would rest on an assumption rather than a cited record.
   Never issue Keep or Reassign on the strength of an inferred claimant alone (step 3) without also citing a record-based basis — an inferred claimant with no corroborating record is a reason to Escalate, not to guess.

8. **Cite every factual claim** to the specific input record ID it came from — Account ID, Rule ID, Opportunity ID — exactly as the other triage/write-back skills in this library require. A classification or recommendation with no cited record behind it must not appear as fact in the output.

## Output Format

Produce one triage entry per disputed account, each with these sections in order:

**Header** — Account ID | Account Name | Parent Account ID (or "none") | Segment/Vertical/Geo | Named/Strategic flag (or `[NEEDS REVIEW]` if unknown).

**Claimants** — a table: `Claimant | Claim Basis | Supporting Record ID(s) | Basis Type (stated / inferred)`.

**Governing Rule** — the Rule ID(s) that match this account, their scope and Effective Start/End dates, and whether the match was clean, superseded, absent, or contradictory (per step 2).

**Classification** — exactly one of the five labels from step 4, with the specific records and rule(s) cited that support it, and a one-to-three-sentence rationale.

**Recommendation** — exactly one of Keep / Reassign / Escalate (step 7), naming the claimant (if Keep/Reassign) or the escalation owner (if Escalate), with the cited record(s) it rests on.

**Data Gaps & Open Items** — every `[NEEDS REVIEW: ...]` raised for this account (missing flag, missing rule, contradictory rules, missing opportunity data, inferred-only claimant, unsupported free-text/Slack/email claim), each on its own line stating exactly what's missing and what would resolve it. If none, write "None."

Close the full output with this exact line: *"This is a classification and recommendation, not an executed change. The RevOps/Sales Ops manager makes and executes any reassignment directly in the CRM."*

## Auditability

- Every Classification and Recommendation names the specific Account ID, Rule ID(s), and Opportunity ID(s) it rests on — a bare assertion like "this looks like a duplicate claim" with no record cited is a defect in the output, not an acceptable shortcut.
- Use only the five classification labels defined in step 4, spelled identically everywhere in the output. Never introduce an unlisted term (e.g., "ambiguous overlap") in their place.
- A missing or contradictory territory rule (step 2) is always surfaced as `[NEEDS REVIEW: ...]` naming the specific rule(s) or the specific gap — never silently resolved by picking the rule that produces a cleaner answer.
- An inferred claimant (step 3 — no explicit claim statement supplied, derived from record fields instead) is always labeled "inferred" in the Claimants table, never presented as if the claimant made a stated claim.
- An unsupported verbal/Slack/email ownership assertion with no Rule ID, Account Owner field, or Opportunity ID behind it is never added to the Claimants table as a competing claim — it is surfaced only in Data Gaps & Open Items as `[NEEDS REVIEW: unsupported claim by <name> on <Account ID> — no record cited]`.
- "No opportunity data provided" and "no open opportunities exist" are never conflated — the first is a data gap flagged `[NEEDS REVIEW]`; the second is a finding that requires the opportunity export to actually be present and checked.
- The Named/Strategic flag, when absent from the input, is flagged `[NEEDS REVIEW]` rather than assumed false — and that unknown itself triggers the Escalate override in step 6, it does not get treated as "probably not strategic."
- Every account's output includes a Data Gaps & Open Items section even when empty ("None") — gaps are never omitted to make the triage entry look cleaner.

## Constraints

- Never execute, or represent as executed, a CRM ownership reassignment, territory rule change, or Account Owner field update — this skill produces a classification and recommendation only; the manager acts on it separately in the CRM.
- Never invent a territory rule, effective date, or rule scope not present in the supplied rule table — a missing or ambiguous rule is a `[NEEDS REVIEW]` flag, never a filled-in guess.
- Never classify a dispute as Legitimate overlap or Stale assignment to avoid escalating a Named/Strategic account — the step 6 override applies regardless of how clean the underlying classification looks.
- Never treat an inferred claimant (derived from a field value, not a stated claim) as equivalent evidence to a claimant with an explicitly stated basis — label it, and never issue Keep/Reassign on an inferred claimant alone.
- Never add an unsupported verbal/Slack/email ownership assertion to the Claimants table as if it were a record-based claim — flag it in Data Gaps & Open Items instead.
- Never collapse "no opportunity data provided" into "confirmed no active opportunities" — the absence of an export is a data gap, not a negative finding.
- Never pick a winner between two contradictory territory rules that both match the same account — flag the rule-table conflict and route to Escalate.
- Never fabricate a record ID, rep name, or date not present in the supplied input.
