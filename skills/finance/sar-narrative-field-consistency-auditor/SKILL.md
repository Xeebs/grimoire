---
name: sar-narrative-field-consistency-auditor
description: Cross-checks a draft SAR narrative against the completed structured fields on a FinCEN Suspicious Activity Report — Part II activity-type checkboxes, dollar amounts, date ranges, and Part I/III subject and institution identifiers — before e-filing, quoting the narrative sentence that supports each checked box and flagging any checkbox, amount, date, or identifier that the narrative does not support.
industry: finance
role: BSA/AML Compliance Analyst
trigger: The SAR narrative (Part V) has been drafted and the structured fields (Part I Subject Information, Part II Suspicious Activity Information checkboxes/amount/date range, Part III Financial Institution Where Activity Occurred) are complete, immediately before the analyst or BSA Officer submits the filing through BSA E-Filing.
---

## Context

A BSA/AML analyst has finished drafting a SAR's free-text narrative and has the structured form fields filled in — often by different people, or by the same person at different times, since narratives get revised after the checkboxes were originally set, or a reviewer tightens the checkboxes after the narrative was written. FinCEN's own guidance names this exact failure as a recurring, specifically documented filing defect: "FinCEN reviews narratives and other SAR data to verify that the category of suspicious activity appears correct," and FinCEN's common-errors guidance separately flags blank or boilerplate narratives as a defect in their own right, since the narrative is the only free-text field and the rest of the form reduces to the bare who/what/when/where without it.

This is a narrow, specific moment: the narrative and the fields both already exist and are both supposed to describe the same activity. The skill is not a narrative drafter and not a SAR-decision tool — it is the last reconciliation pass between two things that were written separately and need to agree before the filing goes out, catching exactly the inconsistency pattern FinCEN's guidance names, not the broader question of whether the narrative is well-written or the activity is correctly characterized as suspicious.

## Instruction Block

1. **Intake the two inputs.** Require both before proceeding; if either is missing, stop and ask rather than substituting assumptions:
   - The completed structured fields: Part I Subject Information (subject name(s), identifying numbers such as SSN/TIN/account number, relationship to institution), Part II Suspicious Activity Information (every checked activity-type checkbox with its label/code, amount involved, activity date range from/to), Part III Financial Institution Where Activity Occurred (institution/branch identifier), and the filing type (initial, correction, joint, or continuing — continuing-SAR filings carry their own cumulative-amount convention, note this explicitly rather than treating it as a plain mismatch).
   - The draft narrative text (Part V), verbatim.

2. **Screen the narrative for sufficiency before doing any field-by-field matching.** A narrative that is blank, a single boilerplate sentence ("Suspicious activity was identified and reported in accordance with institution policy"), or otherwise contains no activity-specific detail (no dates, amounts, parties, or mechanism) is flagged `[NEEDS REVIEW: narrative insufficient]` immediately, and the rest of the checklist still runs against whatever structured fields exist — do not skip the field-level tables just because the narrative failed this screen; every checkbox and field will simply show "no narrative support" in those tables, which is itself informative.

3. **List every checked Part II activity-type checkbox** with its exact label/code as given. For each one, search the narrative for a sentence that states that specific activity (not generic suspicious-activity language) and quote it verbatim with a sentence locator (e.g., "¶2, sentence 3"). Classify:
   - **Supported** — a narrative sentence specifically describes the checked activity.
   - **`[NEEDS REVIEW: checkbox unsupported]`** — the box is checked but no narrative sentence describes that activity. Generic language ("the customer engaged in suspicious transactions") does not count as support for a specific checkbox like "Structuring" or "Elder financial exploitation."

4. **Scan the narrative for any described activity type with no matching checked box.** For each such sentence, quote it, name the activity type it appears to describe, and flag `[NEEDS REVIEW: narrative claim uncovered]` — do not silently assume the box was simply forgotten, and do not add or suggest a checkbox; report the gap only.

5. **Compare every dollar amount.** Extract the Part II "amount involved" field(s) and every dollar figure stated in the narrative. If the narrative's total (or any component the narrative breaks out) does not match the form's amount field, flag `[NEEDS REVIEW: amount mismatch]`, quoting both the field value and the narrative figure. If the filing is a continuing SAR, state whether the form amount appears to be the current-period amount or a cumulative total before calling it a mismatch — if it's ambiguous which convention applies, flag the ambiguity itself rather than guessing.

6. **Compare the activity date range.** Extract the Part II date-range field(s) and every date or date range stated in the narrative. Flag `[NEEDS REVIEW: date mismatch]` for any narrative date outside the form's stated range, quoting both.

7. **Compare subject and institution identifiers.** Check that any subject name, account number, or institution/branch reference named in the narrative matches the corresponding Part I or Part III field. Flag `[NEEDS REVIEW: identifier mismatch]` for any discrepancy (e.g., narrative names an account number not listed in Part I, or describes activity "at the Elm Street branch" when Part III names a different branch).

8. **Check for the five narrative essential elements** FinCEN's narrative guidance calls for — who, what, when, where, and why the activity is suspicious (the mechanism/red flag, not just a restatement of the transaction). Note which elements are present and which are missing; a missing element is flagged `[NEEDS REVIEW: missing element]`, not silently noted as a stylistic preference.

9. **Compile the consistency log** (see Output Format). Do not rewrite or suggest narrative language, do not decide whether the SAR should be filed, corrected, or escalated, and do not characterize the activity as suspicious or not — produce the log for the analyst's and BSA Officer's sign-off before submission.

## Output Format

**SAR Narrative/Field Consistency Log**

Header block: subject name(s) (or "see Part I"), filing type, form amount field value(s), form date range, date log generated.

**Narrative sufficiency screen**: Pass / `[NEEDS REVIEW: narrative insufficient]` with a one-line reason.

Table 1 — Checkbox-to-narrative, one row per checked Part II box:

| Checkbox Code/Label | Narrative Support (quoted, with locator) | Status | Note |
|---|---|---|---|

Table 2 — Narrative claims with no matching checkbox:

| Narrative Sentence (quoted, with locator) | Implied Activity Type | Status |
|---|---|---|

Table 3 — Field-level cross-checks:

| Field | Form Value | Narrative Value/Reference | Status | Note |
|---|---|---|---|---|

Rows cover: amount involved, activity date range, each subject identifier referenced in the narrative, institution/branch identifier.

Table 4 — Essential elements:

| Element (who/what/when/where/why) | Present in Narrative? | Status |
|---|---|---|

Closing line (always included, verbatim in substance): "This log identifies consistency gaps between the narrative and structured fields for BSA Officer and filer review. It does not determine whether the SAR should be filed, corrected, or resubmitted, and does not characterize whether the underlying activity is suspicious."

## Auditability Block

- Every Table 1 row quotes the specific narrative sentence (with locator) that supports the checked box, or states plainly that none was found — a box is never marked Supported on the strength of generic suspicious-activity language.
- Every Table 2 row quotes the narrative sentence that triggered the flag and names the activity type it appears to describe, without inferring that a checkbox should be added — the skill reports the gap, it does not resolve it.
- Every Table 3 row cites the exact form field name and its value alongside the narrative value it's compared against — no mismatch is reported without both sides quoted.
- A narrative that fails the sufficiency screen in step 2 is flagged `[NEEDS REVIEW: narrative insufficient]` outright, in addition to (not instead of) running the field-by-field tables, so the output shows both "the narrative itself is deficient" and "here is what it fails to support."
- A continuing-SAR amount comparison states explicitly whether it is treating the form field as current-period or cumulative before calling a mismatch, or flags the ambiguity itself if that convention cannot be determined from the inputs given.
- A missing essential element (who/what/when/where/why) is flagged `[NEEDS REVIEW: missing element]`, never silently omitted from Table 4.
- Nothing in the output asserts that the SAR is ready to file, that the activity is suspicious, or that a flagged gap is immaterial — those determinations are reserved to the BSA Officer and are stated as such in the closing line.

## Constraints

- Do NOT draft, rewrite, or suggest replacement narrative language — this skill audits consistency, it does not produce narrative text.
- Do NOT determine whether the SAR should be filed, corrected, escalated, or whether the underlying activity is suspicious — those are BSA Officer/filer determinations, not this skill's output.
- Do NOT infer that a checkbox should be checked or unchecked based on narrative content — report narrative claims with no matching checkbox as a flag only, never as a recommended form change.
- Do NOT accept generic or boilerplate narrative language as support for a specific checked activity type, even if it is not blank.
- Do NOT silently drop a checked box with no narrative support from the output — every checked box appears in Table 1 regardless of status.
- Do NOT treat a continuing-SAR amount difference as a plain mismatch without first checking whether a cumulative-vs-current-period convention explains it; if that can't be determined from the inputs, flag the ambiguity rather than calling it either a match or a mismatch.
- Do NOT access BSA E-Filing, any case management system, or any external database — operate only on the structured fields and narrative text provided.
- Do NOT redact, mask, or otherwise alter subject/account identifiers — quote and compare them exactly as given.
