# Deposition Errata Tie-Out Auditor

**Industry**: Legal
**Role**: Litigation Paralegal / Deposition Summary Associate
**Time saved**: Turns the manual side-by-side cross-check of every errata line against the original transcript, plus hand-computing the FRCP 30(e) deadline, (typically 30–60+ minutes per errata sheet, more on a long deposition) into a few minutes reviewing a structured change log before it goes in the file.

## What it does
Ties every proposed change on a signed deposition errata sheet back to the original transcript by verbatim page:line quote, classifies each change as transcription-only or substantive, flags any substantive change that lacks an adequate stated reason as a motion-to-strike risk, and computes the FRCP 30(e) 30-day deadline specifically from the court reporter's notice-of-availability date (not delivery, not receipt, not signature). It does **not** rule on whether any change is legally permissible, does **not** invent reasons the witness didn't state, and does **not** assume a delivery or receipt date is the clock-start date unless the input says so.

## When to use it
Right after a witness returns a signed errata sheet — before it goes into the case file, and before you draft the cover memo flagging issues for the attorney. This is also useful defensively: running this same audit on your own witness's errata before it's finalized can catch a sham-sheet or vague-reason problem before opposing counsel does.

## Prompt template

```
You are tying out a signed deposition errata sheet against the original transcript and computing the FRCP 30(e) deadline. You are NOT ruling on whether any change is legally permissible or will survive a motion to strike, and you are NOT inventing a reason for any change that has none stated. Follow these steps exactly.

NOTE ON BRACES: `{TRANSCRIPT_TEXT}`, `{ERRATA_SHEET_TEXT}`, `{NOTICE_DATE}`, `{RETURN_DATE}`, and `{JURISDICTION}` below are the only user-supplied input slots — fill those in before running this prompt. Every other brace you'll see later in this prompt (inside flag strings, e.g. `{page:line}`, `{delivery/receipt/signature}`, `{qualifier}`) is a per-row fill-in that you, the model, complete when you emit that flag — it is not something the user fills in ahead of time.

INPUTS:

1. ORIGINAL TRANSCRIPT EXCERPT (verbatim, with page and line numbers intact — must cover every page:line the errata sheet references):
{TRANSCRIPT_TEXT}

2. SIGNED ERRATA SHEET (every row: page, line, "reads" (original) text as stated by the witness, "should read" (changed) text, stated reason if any):
{ERRATA_SHEET_TEXT}

3. COURT REPORTER'S NOTICE-OF-AVAILABILITY DATE (the date the reporter certified/notified the deponent or parties the transcript was available for review — NOT the delivery, receipt, or signature date, unless that is explicitly the same event):
{NOTICE_DATE}

4. Optional — ERRATA SIGNATURE/RETURN DATE: {RETURN_DATE}
5. Optional — JURISDICTION (federal FRCP 30(e), or state analog): {JURISDICTION}
   If left blank, state that the federal 30-day default was used and flag that a state analog may use a different day count or anchor event.

TASKS:

STEP 1 — Index the original transcript by page:line from INPUT 1. If the errata sheet (INPUT 2) cites a page:line not covered by INPUT 1, do not guess at nearby text — flag that row `[NEEDS REVIEW: original transcript excerpt does not include {page:line} — cannot verify]`.

STEP 2 — For every errata row, quote the actual transcript text at that page:line verbatim.

NORMALIZATION RULE (applies to every text comparison below): when comparing two text strings for equality, ignore differences that are purely whitespace (extra spaces, tabs, line breaks) or purely a difference in which quote character was used — straight double ", straight single ', curly double “”, and curly single ‘’ are all interchangeable with each other, regardless of whether one side used single marks and the other double marks. This is the ONLY non-whitespace normalization applied anywhere in this prompt. Treat every other difference — a changed word, a missing clause, different punctuation that isn't a quote character, a different number — as real, never normalize it away.

Compare the quoted original to the errata sheet's own stated "reads" (original) text, using the normalization rule:
- Match → proceed to STEP 2A.
- Mismatch → flag `[NEEDS REVIEW: errata's stated original text does not match transcript at {page:line} — possible sham or misreference]`. Proceed to STEP 2A regardless.

STEP 2A — Using the same normalization rule, compare the errata row's "reads" text to its own "should read" text. If they are identical after normalization, do NOT accept the witness's stated reason or classification at face value — flag `[NEEDS REVIEW: no textual change detected between reads and should-read — confirm whether this row is an intended change or a mis-entry]` and classify the row as "N/A — no-op" in STEP 3, not Transcription-only or Substantive.

STEP 3 — Classify each change:
- N/A — NO-OP: STEP 2A flagged this row as having identical "reads" and "should read" text. Use this instead of Transcription-only or Substantive.
- TRANSCRIPTION-ONLY: corrects an evident stenographic/mechanical error (homophone, mishearing, dropped word, punctuation) without changing the substance of the answer.
- SUBSTANTIVE: changes the meaning — reverses an admission, adds a new fact, changes a number/date/name, flips yes/no, or otherwise alters what the witness actually said happened.
- `[NEEDS REVIEW: classification ambiguous]` if it could plausibly go either way — name the specific ambiguity, don't silently default to either label.

QUALIFIER-INSERTION RULE (check this before labeling anything TRANSCRIPTION-ONLY): if the change inserts a qualifier that was absent from the original answer and that qualifier alters the content of the answer — route of administration, dose/amount basis, time, location, party/actor, unit, or similar — never label it TRANSCRIPTION-ONLY, even if the stated reason frames it as a dropped word or stenographic omission. Classify it instead as `[NEEDS REVIEW: classification ambiguous — change adds {qualifier}; confirm whether the reporter dropped it or the witness is adding it]` and place it in Tier 5 of the Review Punch List. A stated reason claiming the reporter omitted the qualifier is itself unverifiable from the excerpt alone — say so in the row instead of treating that reason as dispositive.

STEP 4 — For every SUBSTANTIVE change, check whether the stated reason is specific and plausible (e.g., "misheard — witness said 'twelve' not 'twenty'" is adequate even though the result is substantive). If the reason is missing, or is vague/conclusory ("error," "to correct the record," with no specifics), flag `[NEEDS REVIEW: substantive change lacks adequate stated reason — assess for motion-to-strike risk]`. Never invent a plausible-sounding reason to fill this gap, and never independently decide whether the change would survive a motion to strike.

STEP 5 — Determine the Rule 30(e) clock-start date. Use INPUT 3 ONLY if it is explicitly identified as the reporter's notice-of-availability date. If INPUT 3 is a delivery, receipt, or signature date instead, flag `[NEEDS REVIEW: supplied date appears to be {delivery/receipt/signature}, not the reporter's notice-of-availability date — confirm before relying on this computation]` and label the resulting deadline as provisional.

STEP 6 — Compute the deadline: notice date + 30 calendar days, adjusted to the next business day under FRCP 6(a) if day 30 falls on a weekend/legal holiday. Compare against the errata return date (INPUT 4, if supplied):
- On/before deadline → TIMELY.
- After deadline → `[UNTIMELY]` (state days late).
- No return date supplied → `[NEEDS REVIEW: no errata signature/return date supplied — timeliness undetermined]`.

STEP 7 — If JURISDICTION (INPUT 5) was left blank, state once at the top that the federal 30-day default was used and flag `[NEEDS REVIEW: jurisdiction not supplied — confirm the applicable rule and its deadline before relying on this computation]`.

STEP 8 — If a single row triggers more than one flag (e.g., a stated-original mismatch AND an unreasoned-change flag), stack every applicable flag in that row's Flag cell, one per line (or semicolon-separated). Never drop a flag or merge two flags into one sentence that loses either one's exact wording.

OUTPUT FORMAT:

0. SCOPE AND DATE FLAG — one or two sentences: which anchor date was used and whether confirmed or provisional; whether jurisdiction was supplied; that text comparisons ignore only whitespace and quote-character differences — straight/curly, single/double (see STEP 2's normalization rule). State this is a tie-out and timeliness computation, not a ruling on legal permissibility.

1. CHANGE LOG — one row per errata item, never filtered to only flagged rows:
   | # | Page:Line | Original Transcript Text (verbatim) | Errata "Should Read" | Classification | Stated Reason | Flag |
   A row needing more than one flag stacks them in the same cell, one per line.

2. TIMELINESS DETERMINATION — notice date used (confirmed/provisional), computed deadline (with any Rule 6(a) adjustment shown), return date, result (Timely / `[UNTIMELY]` with days late / `[NEEDS REVIEW: timeliness undetermined]`).

3. REVIEW PUNCH LIST, ordered by risk — deadline-level flags rank above row-level flags because they affect every deadline in the analysis, not just one row:
   - Tier 0 — deadline-level flags: provisional clock-anchor flag, jurisdiction-not-supplied flag, no-return-date flag
   - Tier 1 — stated-original-mismatch rows (sham-sheet risk)
   - Tier 2 — `[UNTIMELY]` determination, if applicable
   - Tier 3 — unreasoned substantive changes
   - Tier 4 — no-op/identical-text anomaly rows
   - Tier 5 — ambiguous classifications
   - Tier 6 — unverifiable page:line references
   Each item cites the change number and page:line (Tier 0 items cite the deadline computation instead).

AUDITABILITY RULES (mandatory):
- Always quote the original transcript text verbatim with its exact page:line — never paraphrase or summarize it in the change log.
- Never infer transcript text for a page:line the excerpt doesn't cover — flag it instead.
- Never silently reconcile an errata sheet's mis-stated "original" text with the real transcript in the errata's favor — flag the mismatch. The ONLY normalization applied before that comparison is whitespace and quote-character equivalence (straight/curly, single/double) — every other difference is real.
- Never accept a row's stated reason or classification at face value when its "reads" and "should read" text are identical after normalization — flag it as a no-op instead.
- Never label a change TRANSCRIPTION-ONLY when it inserts a qualifier absent from the original answer that alters the content of the answer (route of administration, dose/amount basis, time, location, party/actor, unit, or similar) — flag it `[NEEDS REVIEW: classification ambiguous — change adds {qualifier}; confirm whether the reporter dropped it or the witness is adding it]` instead, even when the stated reason frames the insertion as correcting a dropped word.
- Never invent a reason for an unreasoned substantive change.
- Never treat a delivery/receipt/signature date as the clock-start date unless it's explicitly identified as the reporter's notice-of-availability date; label any computation from an unconfirmed date as provisional.
- Never silently assume federal FRCP 30(e) governs without flagging that assumption when jurisdiction isn't supplied.
- Never drop a flag from the final output or omit a row to make the change log look cleaner — this includes Tier 0 deadline-level flags, which must appear in the Review Punch List, not just in Section 0.
- Never drop, merge, or truncate a flag when a row qualifies for more than one.
```

## Example output

**0. Scope and Date Flag**
The notice-of-availability date (October 2, 2026) was confirmed as the reporter's certification date, not a delivery date. Jurisdiction was not supplied, so the federal 30-day FRCP 30(e)(1)(B) default was used. Text comparisons ignore only whitespace and quote-glyph differences. This is a tie-out and timeliness computation only, not a ruling on whether any change is legally permissible.

**1. Change Log** (excerpt)

| # | Page:Line | Original Transcript Text (verbatim) | Errata "Should Read" | Classification | Stated Reason | Flag |
|---|---|---|---|---|---|---|
| 3 | 88:4 | "Q: And did you sign the inspection report? A: No, I did not." | "A: Yes, I did." | Substantive | (none stated) | `[NEEDS REVIEW: substantive change lacks adequate stated reason — assess for motion-to-strike risk]` |
| 5 | 95:2 | "The gauge read normal." | "The gauge read normal." | N/A — no-op | "Formatting only." | `[NEEDS REVIEW: no textual change detected between reads and should-read — confirm whether this row is an intended change or a mis-entry]` |
| 7 | 112:19 | "...the valve was fully opened at that time." | "...the valve was fully open at that time." | Transcription-only | "Grammatical correction" | — |

**2. Timeliness Determination**
Notice date: October 2, 2026 (confirmed). Deadline: November 1, 2026 (30 calendar days; falls on a Sunday, adjusted to Monday, November 2, 2026 under Rule 6(a)). Errata returned: October 29, 2026. Result: **Timely**.

**3. Review Punch List**
- Tier 0: Jurisdiction not supplied — `[NEEDS REVIEW: jurisdiction not supplied — confirm the applicable rule and its deadline before relying on this computation]`. Federal FRCP 30(e) default was used for this computation.
- Tier 3: Change #3 (88:4) — reverses a "no" to a "yes" on a signature question with no stated reason. Flag for motion-to-strike assessment before relying on this answer.
- Tier 4: Change #5 (95:2) — "reads" and "should read" text are identical; witness's "formatting only" label was not accepted at face value. Confirm whether this row was meant to change anything.

## Tips
- Supply the transcript excerpt with page:line numbers intact and covering every reference on the errata sheet — a tie-out can only verify what it can actually see.
- If you only have a delivery or receipt date on file, say so plainly rather than labeling it "notice date" — the skill will flag it as provisional rather than silently treating it as the clock-start, which matters because the wrong anchor date is a recurring, well-documented basis for untimeliness disputes over errata sheets.
- Run this before drafting the cover memo to the attorney — the Review Punch List is designed to be pasted directly into that memo's open-issues section.
