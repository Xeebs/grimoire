---
name: deposition-errata-tie-out-auditor
description: Ties every proposed change on a signed deposition errata sheet back to the original transcript by verbatim page:line quote, classifies each as transcription-only or substantive, flags substantive changes lacking an adequate stated reason as motion-to-strike risk, and computes the FRCP 30(e) 30-day deadline from the court reporter's notice-of-availability date — for litigation paralegals and deposition summary associates processing a returned errata sheet.
industry: legal
role: Litigation Paralegal / Deposition Summary Associate
trigger: A witness has returned a signed errata sheet after reviewing the deposition transcript, and the paralegal or associate must tie each proposed change back to the original testimony, classify it, and confirm the sheet was timely before it goes into the file (and before opposing counsel does the same audit looking for a motion-to-strike angle).
---

## Context

The witness has signed and returned an errata sheet. Under FRCP 30(e)(1), the errata does not replace the transcript — it sits beside it as a supplement, and the witness must give a reason for each change. Courts are split on how much substance an errata may change (some permit near-total reversals if procedurally proper; others reject changes that contradict sworn testimony without a legitimate, non-pretextual reason), and opposing counsel routinely moves to strike sheets that are untimely, unsigned, unreasoned, or that read as a "do-over" of damaging testimony rather than a correction of a transcription error. The 30-day clock in Rule 30(e)(1)(B) runs from when the officer **notifies** the deponent/party that the transcript is available for review — not from delivery, not from the deposition date, and not from when the witness got around to reading it. Files routinely contain only a delivery or receipt date, which is easy to mistake for the notice date; treating the wrong date as the clock start is a recurring, well-known source of untimeliness disputes over errata sheets, independent of any single case.

This tie-out is normally done by hand: someone sits with the errata sheet in one window and the transcript in another, checks each page:line reference, decides whether each change is cosmetic or substantive, and tries to compute the deadline from whatever date happens to be in the file. This skill performs that cross-check mechanically and flags — rather than resolves — every point that needs an attorney's judgment call: a missing or vague reason, an unverifiable page:line, an ambiguous anchor date for the clock, or a classification call that isn't clear-cut.

## Required inputs

The practitioner must supply:

1. **Original transcript excerpt or page:line index** — the actual transcript text (or a page:line-indexed excerpt covering every line the errata sheet references), verbatim, with page and line numbers intact.
2. **The signed errata sheet** — every proposed change, each with its page, line, the "reads" (original) text as stated by the witness, the "should read" (changed) text, and the stated reason (if any).
3. **The court reporter's notice-of-availability date** — the date the reporter certified or otherwise notified the deponent/parties that the transcript was available for reading and signing. If only a delivery, receipt, or signature date is available, say so explicitly rather than substituting it.
4. Optional: the date the errata sheet was signed/returned, the governing jurisdiction (federal FRCP 30(e) vs. a state analog, since the substantive-change standard and sometimes the deadline itself vary), and the deposition date.

If any of 1–3 is missing or incomplete, the skill proceeds with what it has and flags every resulting gap — it does not pause and refuse to produce output, and it does not fill the gap with an assumption.

## Instructions

1. **Index the original transcript.** From the supplied excerpt, build a page:line-addressable reference (e.g., "47:12" = page 47, line 12). If the errata sheet cites a page:line not present in the supplied excerpt, do not guess at nearby text — mark that row `[NEEDS REVIEW: original transcript excerpt does not include {page:line} — cannot verify]`.

2. **Tie out each change.** For every row on the errata sheet, quote the actual original transcript text at that page:line verbatim from the index built in step 1.

   **Normalization rule (applies to every text comparison in this step and in step 2a below):** when comparing two text strings for equality, ignore differences that are purely whitespace (extra spaces, tabs, line breaks) or purely a difference in which quote character was used to mark a quotation — any of straight double `"`, straight single `'`, curly double `“”`, and curly single `‘’` are treated as interchangeable with each other, regardless of whether one side used single marks and the other double marks (reporting software and errata forms are inconsistent about this). This is the only non-whitespace normalization applied anywhere in this skill. Treat every other textual difference — a changed word, a missing clause, different punctuation that isn't a quote character, different numbers — as a real difference, never normalize it away.

   Compare the quoted original against the "reads" text the witness/errata sheet states as the original, using the normalization rule above:
   - If they match, proceed to step 2a.
   - If they don't match (the errata sheet's stated "original" differs from what the transcript actually says at that location), flag `[NEEDS REVIEW: errata's stated original text does not match transcript at {page:line} — possible sham or misreference]`. This is a frequent target of motion-to-strike arguments and must never be silently reconciled in the errata's favor. Proceed to step 2a regardless.

2a. **Check for a no-op row.** Using the same normalization rule, compare the errata sheet's "reads" text against its own "should read" text. If they are identical after normalization, do not accept the witness's stated reason or classification at face value — flag `[NEEDS REVIEW: no textual change detected between reads and should-read — confirm whether this row is an intended change or a mis-entry]` instead of classifying the row as Transcription-only or Substantive. Still run step 1's page:line check and step 2's mismatch check on the row; the no-op flag is additional, not a replacement for those.

3. **Classify each change** as one of:
   - **N/A — no-op** — step 2a flagged this row as having identical "reads" and "should read" text. Do not also assign Transcription-only or Substantive; the no-op flag stands in place of a classification until a human confirms what the row was meant to do.
   - **Transcription-only** — corrects an evident stenographic/mechanical error (homophone, mishearing of a technical term or proper noun, dropped word, punctuation) without altering the substance of the answer given.
   - **Substantive** — changes the meaning of the testimony: reverses an admission, adds a fact not in the original answer, changes a quantity/date/name, flips an affirmative answer to a negative one (or vice versa), or otherwise alters what the witness actually said happened.
   - **`[NEEDS REVIEW: classification ambiguous]`** — the change plausibly reads either way (e.g., clarifying an ambiguous antecedent, correcting a unit of measure that changes the number). State the specific ambiguity in one sentence; do not silently default to the less scrutinized label.

   **Qualifier-insertion rule (check this before labeling anything Transcription-only):** if the change inserts a qualifier that was absent from the original answer and that qualifier alters the content of the answer — route of administration, dose/amount basis, time, location, party/actor, unit, or similar — the change must never be labeled Transcription-only, even when the stated reason frames it as a dropped word or stenographic omission. Classify it instead as `[NEEDS REVIEW: classification ambiguous — change adds {qualifier}; confirm whether the reporter dropped it or the witness is adding it]` and place it in Tier 5 of the Review Punch List. A stated reason asserting the reporter omitted the qualifier is itself an unverifiable claim from the excerpt alone — note that in the row rather than treating the stated reason as dispositive of the classification.

4. **Check reason adequacy for every substantive change.** A substantive change needs a reason that is specific to that change and plausibly explains it (e.g., "misheard — witness said 'twelve' not 'twenty'" ties to a concrete transcription event even though the result is substantive; "to correct the record" or "error" alone does not). For every substantive change where the stated reason is missing, or is vague/conclusory on its face (no specific explanation of what was misunderstood, misheard, or misstated and why), flag `[NEEDS REVIEW: substantive change lacks adequate stated reason — assess for motion-to-strike risk]`. Do not invent a plausible-sounding reason on the witness's behalf, and do not independently decide whether the change will survive a motion to strike — that is counsel's call under the governing jurisdiction's standard, which this skill does not adjudicate (see Constraints).

5. **Determine the anchor date for the 30(e) clock.** Use only a date the input explicitly identifies as the reporter's notice that the transcript was available for review/signing. If the input instead supplies a delivery date, receipt date, or signature date without identifying it as the notice-of-availability date, do not treat it as the clock start — flag `[NEEDS REVIEW: supplied date appears to be {delivery/receipt/signature}, not the reporter's notice-of-availability date — confirm which date starts the Rule 30(e) clock before relying on this computation]` and compute the deadline provisionally from the date given, labeling that computation as provisional.

6. **Compute the deadline.** Deadline = notice-of-availability date + 30 calendar days (FRCP 6(a): if day 30 falls on a weekend or legal holiday, the deadline runs to the next business day — state the actual calculated date, and show the day-30 date even when it's adjusted). Compare the errata sheet's signature/return date (if supplied) against this deadline:
   - On or before the deadline: **Timely**.
   - After the deadline: **`[UNTIMELY]`** — state the number of days late.
   - No return date supplied: state that timeliness cannot be determined and flag `[NEEDS REVIEW: no errata signature/return date supplied — timeliness undetermined]`.

7. **Note jurisdiction scope once, up front.** If no jurisdiction was supplied, state that the 30-day federal FRCP 30(e)(1)(B) period was used as the default and that a state-court analog may differ (some use a different count of days or a different anchor event) — flag `[NEEDS REVIEW: jurisdiction not supplied — confirm the applicable rule and its deadline before relying on this computation]`.

8. **Render multi-flag rows correctly.** A single row can trigger more than one flag (e.g., a stated-original mismatch under step 2 AND an unreasoned-change flag under step 4). When that happens, stack every applicable flag in that row's Flag cell, one per line (or semicolon-separated if the output format can't support line breaks within a cell). Never drop a flag to keep the cell short, and never merge two distinct flags into one combined sentence that loses either flag's exact wording.

9. **Produce the output** (see Output format). Every change gets a row — supported, flagged, and ambiguous alike. Do not filter the table down to only the flagged rows.

## Output format

### 0. Scope and Date Flag
One or two sentences: which anchor date was used for the clock and whether it was confirmed as the notice-of-availability date or is provisional; whether jurisdiction was supplied; that text comparisons ignore only whitespace and quote-character differences (straight/curly, single/double — see step 2's normalization rule). State plainly this is a tie-out and timeliness computation, not a ruling on whether any change is legally permissible or will survive a motion to strike.

### 1. Change Log

| # | Page:Line | Original Transcript Text (verbatim) | Errata "Should Read" | Classification | Stated Reason | Flag |
|---|---|---|---|---|---|---|
| 1 | 47:12 | "I believe it was around twelve units." | "I believe it was around twenty units." | Substantive | "Witness misheard the question and misspoke the number." | — |
| 2 | 52:8 | "We're there." | "We weren't there." | Substantive | (none stated) | `[NEEDS REVIEW: substantive change lacks adequate stated reason — assess for motion-to-strike risk]` |
| 3 | 60:3 | "The gate was closed." | "The gate was closed." | N/A — no-op | "Formatting only." | `[NEEDS REVIEW: no textual change detected between reads and should-read — confirm whether this row is an intended change or a mis-entry]` |

A row needing more than one flag stacks them in the same cell, one per line — see Instructions step 8.

### 2. Timeliness Determination
- Notice-of-availability date used (and whether confirmed or provisional)
- Computed deadline (with Rule 6(a) weekend/holiday adjustment shown if applicable)
- Errata signature/return date
- Result: Timely / `[UNTIMELY]` (days late) / `[NEEDS REVIEW: timeliness undetermined]`

### 3. Review Punch List
Ordered by downstream risk. Deadline-level flags rank above all row-level flags because they affect every deadline in the analysis, not just one row:
- **Tier 0** — Deadline-level flags: `[NEEDS REVIEW: supplied date appears to be ... not the reporter's notice-of-availability date]` (provisional clock anchor), `[NEEDS REVIEW: jurisdiction not supplied]`, and `[NEEDS REVIEW: no errata signature/return date supplied — timeliness undetermined]`.
- **Tier 1** — `[NEEDS REVIEW: errata's stated original text does not match transcript]` rows (sham-sheet risk).
- **Tier 2** — `[UNTIMELY]` determination, if applicable.
- **Tier 3** — `[NEEDS REVIEW: substantive change lacks adequate stated reason]` rows.
- **Tier 4** — `[NEEDS REVIEW: no textual change detected between reads and should-read]` rows (no-op/identical-text anomaly).
- **Tier 5** — `[NEEDS REVIEW: classification ambiguous]` rows.
- **Tier 6** — `[NEEDS REVIEW: original transcript excerpt does not include {page:line}]` rows.
Each item cites the specific change number and page:line it refers to (Tier 0 items cite the deadline computation instead, since they aren't tied to one row). A row with multiple flags appears once per applicable tier so each flag is visible where a reviewer scanning that tier would expect to find it.

## Auditability block

- Every row in the change log quotes the original transcript text verbatim from the supplied excerpt, cited by exact page:line — the skill never paraphrases or summarizes the original testimony in place of quoting it.
- Text comparisons (errata "reads" vs. transcript; errata "reads" vs. errata "should read") ignore only whitespace and the choice of quote character — straight or curly, single or double (`" ' “ ” ‘ ’`) are all treated as equivalent to each other (see step 2's normalization rule). This is the only non-whitespace normalization the skill ever applies; any other difference is treated as real and either flagged as a mismatch or classified as an actual change, never silently smoothed over.
- `[NEEDS REVIEW: classification ambiguous — change adds {qualifier}; ...]` also applies — independent of whether the change plausibly reads either way on its face — whenever a change inserts a qualifier absent from the original answer that alters the content of the answer (route of administration, dose/amount basis, time, location, party/actor, unit, or similar). The skill never labels such a change Transcription-only, and never treats a stated reason claiming the reporter dropped the qualifier as verified fact. (Tier 5, per the qualifier-insertion rule in step 3.)
- `[NEEDS REVIEW: original transcript excerpt does not include {page:line} — cannot verify]` applies whenever the errata sheet references a page:line the supplied transcript excerpt does not cover. The skill never infers nearby text to fill the gap. (Tier 6 in the Review Punch List.)
- `[NEEDS REVIEW: errata's stated original text does not match transcript at {page:line} — possible sham or misreference]` applies whenever the errata sheet's own quoted "reads" text disagrees (beyond whitespace/quote-glyph normalization) with what the indexed transcript actually shows at that location. (Tier 1.)
- `[NEEDS REVIEW: no textual change detected between reads and should-read — confirm whether this row is an intended change or a mis-entry]` applies whenever a row's "reads" and "should read" text are identical after normalization. The skill never accepts the witness's own stated reason or classification label at face value for that row. (Tier 4.)
- `[NEEDS REVIEW: classification ambiguous]` applies whenever a change could reasonably be read as either transcription-only or substantive; the specific ambiguity is named in the row rather than silently resolved toward either label. (Tier 5.)
- `[NEEDS REVIEW: substantive change lacks adequate stated reason — assess for motion-to-strike risk]` applies whenever a substantive change has no stated reason, or a reason too vague or conclusory to explain the specific change. The skill never drafts or infers a reason to fill this gap. (Tier 3.)
- `[NEEDS REVIEW: supplied date appears to be {delivery/receipt/signature}, not the reporter's notice-of-availability date]` applies whenever the clock-start date wasn't explicitly identified as the reporter's availability notice; any deadline computed from such a date is labeled provisional, never presented as a confirmed deadline. (Tier 0.)
- `[NEEDS REVIEW: jurisdiction not supplied]` applies once, up front, whenever no governing jurisdiction was given, since the federal 30-day default may not match a state analog's day count or anchor event. (Tier 0.)
- `[NEEDS REVIEW: no errata signature/return date supplied — timeliness undetermined]` applies whenever there is no return date to compare against the computed deadline. (Tier 0.)
- A row that triggers more than one flag shows every applicable flag stacked in its Flag cell — none is dropped or merged into a single combined sentence (see Instructions step 8).
- No flag is ever silently dropped from the final output to make the change log look cleaner — the Review Punch List exists precisely to surface every open flag, including the deadline-level Tier 0 flags, in one place for the attorney.

## Constraints (must NOT)

- Must NOT rule on whether any change — timely or not, reasoned or not — is legally permissible under the governing jurisdiction's substantive-change standard, and must NOT invent, cite, or imply case law beyond what the practitioner supplies. Courts are genuinely split on this (permissive jurisdictions allow broad substantive changes with a stated reason; others reject anything that contradicts sworn testimony); that determination belongs to counsel. This skill does not cite any specific case for any proposition — if the practitioner wants a holding applied, they must supply the citation.
- Must NOT treat a delivery, receipt, or signature date as the Rule 30(e) clock-start date unless the input explicitly identifies it as the reporter's notice-of-availability date. Mistaking the wrong date for the clock start is a recurring source of real untimeliness disputes, so this computation must always be labeled provisional when the anchor date isn't confirmed.
- Must NOT invent or infer a reason for a substantive change that has none stated, even a plausible-sounding one — flag it instead.
- Must NOT accept a row's stated reason or classification label at face value when its "reads" and "should read" text are identical after normalization — flag it as a no-op instead of classifying it.
- Must NOT label a change Transcription-only when it inserts a qualifier absent from the original answer that alters the content of the answer (route of administration, dose/amount basis, time, location, party/actor, unit, or similar) — flag it `[NEEDS REVIEW: classification ambiguous — change adds {qualifier}; confirm whether the reporter dropped it or the witness is adding it]` instead, even if the stated reason frames the insertion as correcting a dropped word.
- Must NOT alter, correct, or "clean up" the original transcript text or the errata sheet's text when quoting them — quote both verbatim, errors and all.
- Must NOT silently resolve a page:line that the supplied transcript excerpt doesn't cover by inferring what the testimony probably said.
- Must NOT omit any errata row from the Change Log, including rows with no flags — a filtered "problems only" table defeats the purpose of a full tie-out.
- Must NOT assume federal FRCP 30(e) applies without flagging that assumption when no jurisdiction is supplied, since some states use a different deadline length or a different anchor event entirely.
- Must NOT drop, merge, or truncate any flag when a single row qualifies for more than one — stack all applicable flags in that row's Flag cell.
- Must NOT omit any flag from the Review Punch List, including the Tier 0 deadline-level flags (provisional anchor, jurisdiction not supplied, no return date) — every flag generated anywhere in the output must appear in the punch list under its tier.
