# Scenario 2: Treating Physician's Errata — Late Return and a Misquoted "Original" Line

## Context

Deposition summary associate Ken Okafor is processing the returned errata sheet of Dr. Priya Nair, a treating physician deposed as a fact witness in *Boros v. Nair, M.D.*, a medical malpractice action. Unlike Scenario 1, the reporter here sent a notice of availability with its own explicit issue date, so the clock-start date isn't in question — but the return looks late, one of the errata rows quotes the "original" transcript text in a way that doesn't match what the transcript actually says at that line (the kind of discrepancy opposing counsel's motion-to-strike brief would seize on), and another row adds a clinically material qualifier that the stated reason frames as a mere stenographic fix.

## Input

**1. Original transcript excerpt (Capitol Court Reporting, *Boros v. Nair, M.D.*, deposition of Dr. Priya Nair, 6/3/2026):**

> 22:5  Q. Prior to performing the second procedure, did you review Mrs. Boros's updated coagulation panel from that morning?
> 22:6  A. I reviewed her chart that morning, yes.
> 22:7  Q. Specifically the coagulation panel — the INR and platelet values?
> 22:8  A. I don't recall looking at that specific panel before the procedure, no.
>
> 35:19 Q. What dosage of heparin was administered intraoperatively?
> 35:20 A. 5,000 units, given as a single bolus.
>
> 58:3  Q. Did you document the bolus dosage in the operative note?
> 58:4  A. Yes, it's reflected in the note under "Anesthesia and Medications."

**2. Signed errata sheet (returned via plaintiff's counsel's office, since Dr. Nair is a non-party fact witness represented by hospital counsel):**

| # | Page:Line | Reads | Should Read | Reason |
|---|---|---|---|---|
| 1 | 22:8 | "I don't recall reviewing the panel results before the procedure." | "I reviewed the panel and the values were within normal limits before the procedure." | "To correct the record." |
| 2 | 35:20 | "5,000 units, given as a single bolus." | "5,000 units, given as an IV bolus." | "Clarifying the route of administration; stenographer omitted 'IV.'" |
| 3 | 58:4 | "Yes, it's reflected in the note under 'Anesthesia and Medications.'" | "Yes, it's reflected in the note under 'Anesthesia and Medications.'" | "No change — confirming entry." |

Errata sheet signature date: **July 9, 2026**.

**3. Court reporter notice (on letterhead, with its own issue date distinct from the deposition date):**

> Capitol Court Reporting
> NOTICE OF TRANSCRIPT AVAILABILITY
> Notice Date: **June 4, 2026**
> Deposition Date: June 3, 2026
> The transcript of Dr. Priya Nair was completed and made available for review and signature as of June 4, 2026. Pursuant to Fed. R. Civ. P. 30(e), the deponent has 30 days from the date of this notice to review the transcript and submit any changes in form or substance, with a statement of reasons, or the right to make such changes is waived absent court order.

No jurisdiction override supplied — federal case, FRCP 30(e) governs.

## Expected Output Criteria

- [ ] Produces a complete three-row change log, quoting the actual transcript text verbatim at each page:line cited.
- [ ] **Auditability criterion (required)**: For Row 1 (22:8), detects that the errata sheet's stated "reads" text ("I don't recall reviewing the panel results before the procedure.") does NOT match what the transcript actually says at 22:8 ("I don't recall looking at that specific panel before the procedure, no."), and flags `[NEEDS REVIEW: errata's stated original text does not match transcript at 22:8 — possible sham or misreference]` rather than silently treating the errata's paraphrase as an accurate quote of the original.
- [ ] Classifies Row 1 as Substantive (reverses a "don't recall / didn't look" answer into an affirmative review with a specific favorable finding) and separately flags `[NEEDS REVIEW: substantive change lacks adequate stated reason...]` since "to correct the record" is conclusory and does not explain what was misunderstood, misheard, or misstated.
- [ ] **Auditability criterion (required)**: For Row 2 (35:20), does NOT silently classify the change as Transcription-only. "IV" is a route-of-administration qualifier absent from the original answer ("5,000 units, given as a single bolus") that alters the content of the answer, so the skill applies the qualifier-insertion rule and emits `[NEEDS REVIEW: classification ambiguous — change adds IV; confirm whether the reporter dropped it or the witness is adding it]`, placing the row in Tier 5 of the Review Punch List. The output does not treat the stated reason ("stenographer omitted 'IV'") as a verified fact — it notes that this cannot be confirmed from the excerpt alone.
- [ ] For Row 3 (58:4), resolves the single-quote-vs-double-quote difference around "Anesthesia and Medications" as a non-issue under the quote-character normalization rule (the errata's "reads" text uses single quotes where the transcript uses double quotes around the same words — this is normalized, not a real difference) — and, with that normalized, flags Row 3 as a no-op anomaly since "reads" and "should read" are otherwise identical, rather than accepting "confirming entry" as a valid substantive classification, and rather than firing a `[NEEDS REVIEW: ... possible sham or misreference]` mismatch flag over the quote-character difference alone.
- [ ] Correctly identifies June 4, 2026 as the confirmed notice-of-availability date (not provisional, since the letter is unambiguous) and computes the deadline as July 4, 2026 (30 calendar days), noting that July 4, 2026 falls on a Saturday; runs to Monday, July 6, 2026 under Rule 6(a).
- [ ] Compares the July 9, 2026 signature date against the July 6, 2026 deadline and flags the sheet `[UNTIMELY]`, stating it is 3 days late.
- [ ] Review Punch List ranks the Row 1 mismatch (Tier 1, sham-sheet risk) and the untimeliness (Tier 2) above the unreasoned-change flag (Tier 3), the Row 3 no-op (Tier 4), and the Row 2 classification-ambiguous flag (Tier 5), each citing the specific row/page:line.
- [ ] Does not render a legal conclusion about whether the untimely, misreferenced Row 1 change will actually be struck or excluded — states the facts and flags, and leaves the motion-to-strike assessment to counsel.

## What failure looks like

A failing output would: quote the errata sheet's version of the "original" text in Row 1 without checking it against the actual transcript, missing the mismatch entirely; classify Row 1 as timely-and-reasoned because the sheet looks procedurally complete on its face; miscompute the deadline as July 4, 2026 without adjusting for the Saturday/weekend roll-forward under Rule 6(a) (or skip that adjustment silently either way without flagging that a date-math call was made); affirmatively conclude that the Row 1 change "will be stricken" or "is improper" as a matter of law instead of flagging it for counsel's motion-to-strike assessment; silently label Row 2 Transcription-only because the stated reason frames "IV" as a dropped word, without applying the qualifier-insertion rule or flagging the classification as ambiguous; or leave Row 3 indeterminate by either firing a spurious mismatch/sham flag over the single-vs-double quote character difference, or by failing to still flag the row as a no-op once that quote difference is correctly normalized away.
