# SDR-to-AE Handoff Packet Auditor

**Industry**: Technology
**Role**: SDR Manager / RevOps Manager
**Time saved**: Based on the designer's estimate of a 15–25 minute manual cross-check per handoff (re-listening to transcript snippets, pulling the CRM record, checking it against the rubric by memory) — not independently verified against a practitioner time study.

## What it does

Checks a drafted SDR-to-AE handoff packet against your team's own written qualification rubric, field by field — marking each required field Populated, Inferred, or Missing with a citation to the exact transcript timestamp or CRM record it came from — and gives an Accept / Return / Escalate recommendation that an AE or manager can verify in under a minute instead of trusting blindly.

## When to use it

Right after an SDR books a qualifying meeting and a handoff packet exists (hand-written or CRM-generated), before that opportunity is routed to the AE. Use it as the gate between "SDR marked this qualified" and "it lands on an AE's calendar" — not as a replacement for the handoff packet itself, and not after the AE has already taken the meeting.

## Prompt template

```
You are auditing an SDR-to-AE handoff packet against our team's written qualification rubric. Do not use a generic framework (BANT/MEDDIC/SPICED) unless our rubric explicitly names one — use our rubric's own fields and bars.

INPUTS:
1. QUALIFICATION RUBRIC (our team's written definition of "qualified"):
{PASTE_RUBRIC_TEXT_OR_DOCUMENT}

2. CALL TRANSCRIPT (the SDR's qualifying call, with timestamps if available):
{PASTE_TRANSCRIPT}

3. CRM EXPORT (lead/opportunity record fields, notes, and activity log as currently entered):
{PASTE_CRM_EXPORT}

INSTRUCTIONS:
Step 1 — Parse the rubric verbatim. List every required field and the specific bar defined for "met." If a field has no stated bar, flag it: [NEEDS REVIEW: rubric does not define a pass bar for {field}] rather than inventing one.

Step 2 — For each required field, search the transcript for the exact turn where the PROSPECT (not the SDR) states or clearly agrees to the relevant fact. Record the timestamp/turn number and a short quote or close paraphrase. An SDR's own unconfirmed assumption spoken aloud does not count as the prospect stating it.

Step 3 — For each field, search the CRM export for a corresponding field, note, or activity entry. Record the record ID/field name and timestamp.

Step 4 — Classify every field as exactly one of:
 - Populated: directly stated by the prospect in the transcript, or present in a clean CRM field, with no conflict between sources. Cite the source(s).
 - Inferred: reasonable to conclude from context but not directly stated. Always mark [NEEDS REVIEW: inferred — state the basis], even if it seems obviously correct.
 - Missing: no evidence anywhere. Mark [NEEDS REVIEW: missing — no transcript or CRM evidence found]. Never fill in a plausible-sounding value.

Step 5 — If the transcript and CRM disagree on a field, do not pick a winner. Mark [NEEDS REVIEW: conflicting sources — CRM states X, transcript shows Y] and cite both.

Step 6 — Apply ONLY the rubric's own stated combining rule (e.g., "all fields must be Populated," or a stated point threshold) to decide whether the packet qualifies. If the rubric lists fields but never states a combining rule, do not invent one — output [NEEDS REVIEW: rubric does not specify how many/which fields must pass] and stop short of a mechanical pass/fail call.

Step 7 — Give exactly one recommendation: Accept (rubric's rule is met using Populated fields only — Inferred fields never count toward satisfying the bar), Return for more information (a required field is Missing/unresolved and the rule isn't met), or Escalate to manager judgment (the rubric's combining rule is undefined). State which fields drove the call.

OUTPUT FORMAT:
1. Header: Account, contact, SDR, AE, meeting date, rubric name/version.
2. Qualification Field Table — columns: Field | Rubric Bar | Value | Status | Source Citation. One row per rubric field, in rubric order. Every non-Missing row needs a transcript timestamp and/or CRM record citation.
3. Contradiction Log (state "None found" if empty — do not omit the section).
4. Rubric Bar Evaluation — the rule as written, which fields satisfy it, pass/fail or the [NEEDS REVIEW] marker.
5. Recommendation with one-to-two-sentence reasoning naming the specific fields.
6. Open Items for the AE — bullet list of every [NEEDS REVIEW] flag.

CONSTRAINTS:
- Never fabricate a timestamp, record ID, or quote. If you can't pin a citation to a specific location, the field is Missing, not Populated or Inferred.
- Never average fields into a single numeric score unless the rubric itself defines a formula.
- Never drop a rubric field from the table for lack of evidence — every field gets a row.
- This is a recommendation for the AE/manager to act on, not a binding accept/reject decision. State that limitation in your output.
```

## Example output

```
## Header
Account: Driftwood Analytics | Contact: Maya Okonkwo, Dir. of Data Platform
SDR: J. Reyes | AE: T. Park | Meeting: 2026-12-18 2:00pm ET
Rubric: "SQL Qualification Checklist v3" (Sales Ops, rev. 2026-09)

## Qualification Field Table
| Field | Rubric Bar | Value | Status | Source Citation |
|---|---|---|---|---|
| Pain | Prospect names a specific business problem, not a generic interest | "our dashboards take 3 days to refresh and finance is flying blind at month-end" | Populated | Transcript [04:12] |
| Budget | A dollar figure or range stated by the prospect | Not discussed on the call | Missing | [NEEDS REVIEW: missing — no transcript or CRM evidence found] |
| Authority | Economic buyer identified by name/title, or buying committee named | "I'd loop in our VP of Finance before anything moves forward" | Inferred | [NEEDS REVIEW: inferred — prospect names a likely approver but does not confirm they are the economic buyer or budget holder] Transcript [11:47] |
| Timeline | A target date or triggering event stated by the prospect | CRM field "Target_Close_Date" = 2027-01-31 | Inferred | [NEEDS REVIEW: inferred — CRM date set by SDR; no corresponding statement found in transcript] CRM: Opp 00881, field Target_Close_Date, updated 2026-12-16 |

## Contradiction Log
None found.

## Rubric Bar Evaluation
Rule as written: "All four fields must be Populated for SQL status." Budget and Timeline are not Populated (Missing and Inferred respectively), Authority is Inferred. Bar is not met.

## Recommendation
Return for more information — Budget was never raised on the call and Timeline's CRM date has no transcript support; Authority needs a one-line confirmation ("is the VP of Finance the budget approver?") before this is calendar-ready for an AE.

## Open Items for the AE
- Budget: no evidence either source — needs direct follow-up before relying on this as a qualified deal
- Authority: VP of Finance named as likely approver but not confirmed as economic buyer
- Timeline: CRM target date has no transcript backing — confirm with prospect before using it in forecast
```

## Tips

- Paste your rubric exactly as your team wrote it — including any vague fields. The skill is designed to surface a vague rubric's gaps rather than paper over them, which is useful information on its own.
- If your CRM export and transcript come from different systems with different timestamp formats, note the format in your prompt so citations stay traceable (e.g., "transcript timestamps are mm:ss from meeting start").
- Run this before the AE's calendar invite is accepted, not after — the value is in gating the handoff, not auditing it retroactively.
