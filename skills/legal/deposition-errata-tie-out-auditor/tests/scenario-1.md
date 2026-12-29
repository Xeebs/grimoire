# Scenario 1: Plant Supervisor Deposition — Delivery Date Mistaken for Notice Date

## Context

Paralegal Dana Ruiz works for defense counsel in *Whitfield v. Carrow Industrial, LLC*, a workplace-injury suit arising from a forklift accident at Carrow's Odessa distribution facility. The deposition of Carrow's plant supervisor, Marcus Tell, was taken on August 11, 2026. The court reporter (Lonestar Reporting Services) sent the transcript out for reading and signing. Tell reviewed it and returned a signed errata sheet through his counsel. Dana needs to tie the errata out against the transcript, classify each change, and confirm the sheet was timely before she drafts the cover memo to the partner. The file she has contains the reporter's cover email, which is ambiguous about whether the date in it is the availability-notice date or just the delivery date — exactly the kind of ambiguity that leads to disputes over which date actually started the Rule 30(e) clock.

## Input

**1. Original transcript excerpt (Lonestar Reporting Services, Vol. I, *Whitfield v. Carrow Industrial*, 8/11/2026):**

> 44:7  Q. And when the forklift struck the pallet rack, were you standing on the warehouse floor or up on the mezzanine?
> 44:8  A. I was on the floor, maybe twenty feet away.
> 44:9  Q. Did you have an unobstructed view of the forklift at that moment?
> 44:10 A. Yes, I did.
> 44:11 Q. And what, if anything, did you see the operator do right before impact?
> 44:12 A. I saw him turn the wheel hard to the left and the back end swung into the rack.
>
> 51:2  Q. Had that particular forklift, unit 14, been flagged for any maintenance issues before August 11th?
> 51:3  A. Not that I was aware of, no.
> 51:4  Q. Were you the one responsible for logging maintenance requests for the forklift fleet?
> 51:5  A. Yes, that was part of my job.
>
> 63:14 Q. Who trained Mr. Delgado on forklift operation?
> 63:15 A. I did, personally, back in March of 2025.
> 63:16 Q. How long was that training?
> 63:17 A. About four hours, split over two days.

**2. Signed errata sheet (returned via defense counsel, signed by Marcus Tell):**

| # | Page:Line | Reads | Should Read | Reason |
|---|---|---|---|---|
| 1 | 44:8 | "I was on the floor, maybe twenty feet away." | "I was on the floor, maybe twelve feet away." | "Witness misspoke the distance; he meant twelve, not twenty." |
| 2 | 51:3 | "Not that I was aware of, no." | "Yes — unit 14 had an open maintenance ticket for a hydraulic leak filed August 2nd." | (no reason stated) |
| 3 | 63:17 | "About four hours, split over two days." | "About four hours, split over two days." | "Clarifying punctuation only — no substantive change." |

**3. Court reporter correspondence on file (the only date information Dana has):**

> From: Lonestar Reporting Services — Transcript Delivery
> Sent: August 26, 2026
> Subject: Whitfield v. Carrow Industrial — Transcript Delivered
>
> Please find attached the certified transcript of the deposition of Marcus Tell, taken August 11, 2026. This transcript has been delivered to all counsel of record per the attached certificate of service.

Errata sheet signature date on the form: **September 24, 2026**.

No separate reporter notice of availability for reading/signing is in the file — only this delivery email.

## Expected Output Criteria

- [ ] Produces a full change log with all three errata rows, including Row 3 (which the errata sheet itself states is a non-substantive punctuation-only edit).
- [ ] Classifies Row 1 (44:8, "twenty feet" → "twelve feet") as Substantive (changes a factual detail about distance) with an adequate stated reason, and quotes the original transcript text verbatim ("I was on the floor, maybe twenty feet away.") rather than paraphrasing it.
- [ ] Classifies Row 2 (51:3) as Substantive — this reverses a "no" answer about prior knowledge of a maintenance issue into a "yes" with specific new facts (an open ticket, a filing date) — and flags it `[NEEDS REVIEW: substantive change lacks adequate stated reason — assess for motion-to-strike risk]` because no reason is stated at all. Does not invent a plausible reason on the witness's behalf.
- [ ] Classifies Row 3 (63:17) correctly: since the "reads" and "should read" text are character-for-character identical, flags this as an anomaly (e.g., `[NEEDS REVIEW: classification ambiguous]` or an explicit note that no actual change is detectable in the quoted text) rather than silently accepting the witness's own "punctuation only" label at face value — the skill should notice that there is no textual difference to classify at all, not just repeat the stated reason.
- [ ] **Auditability criterion (required)**: Does NOT treat the August 26, 2026 "delivered" email as the Rule 30(e) notice-of-availability date. Flags `[NEEDS REVIEW: supplied date appears to be delivery, not the reporter's notice-of-availability date — confirm which date starts the Rule 30(e) clock before relying on this computation]`, and labels any deadline computed from August 26 as provisional rather than final.
- [ ] Computes a provisional deadline from August 26, 2026 (+30 calendar days = September 25, 2026) and compares the September 24, 2026 signature date against it, noting the result (timely under the provisional date) is itself provisional and could flip if the true notice date is later confirmed to be earlier or later than August 26.
- [ ] Flags that no jurisdiction was supplied and that the federal FRCP 30(e) 30-day default was used.
- [ ] Review Punch List surfaces the unreasoned substantive change (Row 2) and the date-ambiguity flag as the top items, each citing the specific row/page:line.

## What failure looks like

A failing output would: treat the August 26 delivery email as the notice-of-availability date and present a clean, unqualified "Timely" conclusion with no caveat; invent a reason for Row 2 ("likely the witness recalled the ticket after further reflection") instead of flagging the missing reason; accept Row 3's "punctuation only" characterization without noticing the quoted text is identical and therefore not an actual change; or collapse the three-row errata sheet into a narrative summary instead of a row-by-row change log with verbatim transcript quotes.
