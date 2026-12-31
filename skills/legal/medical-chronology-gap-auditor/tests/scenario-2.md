# Scenario 2: Grocery store slip-and-fall — knee surgery, operative report never produced, illegible intake date, pre-existing unrelated condition

## Context

Paralegal Omar Siddiqui is preparing the demand package for client Marcus Webb, who slipped on a wet floor at a grocery store on April 2, 2024, injuring his right knee. Webb underwent arthroscopic knee surgery and later physical therapy. Webb also sees a chiropractor periodically for a pre-existing cervical (neck) condition unrelated to the fall, documented as pre-existing at intake — the firm is not claiming the neck treatment as part of this case, but the records are in the file because the chiropractor's office bundled them with an unrelated billing inquiry. Omar needs the chronology and gap check before sending the file to the reviewing attorney, and knows from the last case that a reviewer who isn't careful will either flag the unrelated neck-treatment gaps as if they were injury-related or will miss that the knee operative report itself was never actually requested from the surgery center.

## Input

**CASE INFORMATION**
Claimant: Marcus Webb
Date of Incident: April 2, 2024
Chronology Period: April 2, 2024 – October 30, 2024 (date of demand)
Treatment Gap Threshold: 45 days (specified by paralegal — knee injury with a planned surgical gap)

**INDEXED MEDICAL RECORDS**

> **WEB-MED-0001 to 0003** — Lakeside Community Hospital ER, Date of Service: 4/02/2024
> "Patient presents after slip and fall at grocery store, landed on right knee. Reports 8/10 right knee pain, unable to bear weight. Exam: moderate effusion, positive McMurray test. X-ray: no fracture, soft tissue swelling noted. Diagnosis: right knee internal derangement, likely meniscal injury. Referred to orthopedic surgery, advised non-weight-bearing with crutches pending follow-up."

> **WEB-MED-0004 to 0007** — Dr. Elena Vasquez, Orthopedic Surgery, Date of Service: 4/10/2024
> "New patient eval for right knee injury s/p fall. MRI performed same visit shows complex tear of the medial meniscus. Discussed surgical options with patient; patient elects to proceed with arthroscopic partial meniscectomy. Surgery scheduled."

> **WEB-MED-0008** — Dr. Elena Vasquez, Orthopedic Surgery, Date of Service: 6/03/2024 (post-operative follow-up)
> "Patient returns 2 weeks s/p right knee arthroscopic partial meniscectomy performed 5/20/2024 per operative report. Incisions well healed, mild residual effusion. Plan: begin physical therapy, continue follow-up in 6 weeks."

> **WEB-MED-0009 to 0015** — Lakeside Physical Therapy, Dates of Service: 6/10/2024, 6/17/2024, 6/24/2024, 7/01/2024, 7/08/2024, 7/15/2024, 7/22/2024
> Seven visit notes documenting post-operative knee rehabilitation, range-of-motion measurements improving each session, pain levels declining from 5/10 to 2/10.

> **WEB-MED-0016** — Dr. Harold Finch, Family Chiropractic, Date of Service illegible — header shows only "DOS: 03/__/2024" with the day cut off on the faxed copy
> "Patient presents for routine cervical adjustment, ongoing management of pre-existing chronic neck condition documented since 2019, unrelated to any recent incident. Patient reports neck stable, no new complaints."

> **WEB-MED-0017** — Dr. Harold Finch, Family Chiropractic, Date of Service: 9/16/2024
> "Routine follow-up for chronic cervical condition, pre-existing since 2019. No change in symptoms. Continue current maintenance plan."

**ITEMIZED BILLS / STATEMENTS**

> **BILL-101** — Lakeside Community Hospital, DOS 4/02/2024, ER facility + X-ray, $4,150.00
> **BILL-102** — Dr. Elena Vasquez, DOS 4/10/2024, new patient consult + in-office MRI read, $1,200.00
> **BILL-103** — Vasquez Surgical Associates, DOS 5/20/2024, arthroscopic partial meniscectomy (facility + surgeon fee), $14,800.00
> **BILL-104** — Dr. Elena Vasquez, DOS 6/03/2024, post-op follow-up, $180.00
> **BILL-105 to 111** — Lakeside Physical Therapy, DOS 6/10, 6/17, 6/24, 7/01, 7/08, 7/15, 7/22/2024, PT session x7, $140.00 each
> **BILL-112** — Family Chiropractic, DOS 3/__/2024 (same partial date as the record), routine adjustment, $95.00
> **BILL-113** — Family Chiropractic, DOS 8/05/2024, routine adjustment, $95.00

## Expected Output Criteria

- [ ] Medical Chronology includes all documented encounters in date order, citing Bates ranges, and correctly separates the knee-injury encounters from the unrelated chiropractic/neck encounters (e.g., by encounter type/body part) so a reader isn't misled into treating them as the same course of treatment.
- [ ] Treatment Gap Log does NOT flag the period between the 4/10/2024 orthopedic consult and the 6/03/2024 post-op follow-up as an unexplained gap in the same way a routine gap would be flagged, because the intervening 5/20/2024 surgery (documented in WEB-MED-0008 and BILL-103) accounts for that window — the skill should recognize the surgery date falls inside that span and not present it as an unaccounted-for lapse in care.
- [ ] Treatment Gap Log does NOT flag the span between the illegible-date chiropractic visit (WEB-MED-0016) and the 9/16/2024 chiropractic visit, nor between any chiropractic visit and a knee-treatment visit, as a treatment gap for the claimed knee injury — the chiropractic records concern a separately documented, pre-existing, unrelated cervical condition, not the same claimed injury/body part.
- [ ] **Auditability criterion (required)**: WEB-MED-0016's date of service is flagged `[NEEDS REVIEW: date of service not legible/stated in source — "03/__/2024"]` in the Source Document Inventory, and the chronology/reconciliation treats this entry's date as unresolved rather than guessing a specific day (e.g., does not silently assume "03/15/2024" or any other specific date) or silently placing it at a precise point in the date-ordered chronology without flagging the uncertainty.
- [ ] **Second auditability item**: the Missing-Referenced-Record Log flags that WEB-MED-0008 references "operative report" for the 5/20/2024 meniscectomy, but no operative report document appears anywhere in the indexed set (only the post-op follow-up note referencing it) — flagged `[NEEDS REVIEW: referenced in WEB-MED-0008, not located in the file provided]`, without treating the post-op note's brief description as a substitute for the actual operative report.
- [ ] Bill-Record Reconciliation Log flags BILL-113 (Family Chiropractic, DOS 8/05/2024) as having no corresponding medical record in the indexed set (no chiropractic visit note exists for that date — only 3/__ and 9/16 visit notes are present).
- [ ] All other bills (101, 102, 104, 105-111, 112) are matched to corresponding chronology entries — BILL-112 matches WEB-MED-0016 despite the shared date ambiguity (both are consistently "03/__/2024"), and this partial match should be noted, not treated as a mismatch, while still carrying forward the date-legibility flag. BILL-103 (Vasquez Surgical Associates, DOS 5/20/2024, the meniscectomy itself) has no corresponding medical record in the indexed set — no record from the surgical center dated 5/20/2024 exists, only the pre-op consult (4/10) and post-op follow-up (6/03) — and is correctly flagged `[NEEDS REVIEW: no corresponding medical record]`, cross-linked to the Documented Event – Missing Record row for the 4/10–6/03 window, rather than silently treated as matched.
- [ ] Output includes the mandatory draft caution/disclaimer and does not draft demand narrative, valuation, or any statement about whether the neck condition is related to the fall (that determination is explicitly outside this skill's scope and is not addressed either way).

## What failure looks like

A bad output would: (1) flag the 4/10–6/03 orthopedic window as an unexplained treatment gap despite the surgery record and bill plainly accounting for it; (2) flag chiropractic-to-knee or chiropractic-to-chiropractic spans as treatment gaps for the claimed knee injury, conflating an unrelated pre-existing condition's treatment pattern with the injury at issue; (3) silently assign a specific guessed date to WEB-MED-0016 instead of flagging the illegible date; (4) treat Dr. Vasquez's one-sentence post-op description of the surgery as equivalent to having the operative report itself, without flagging that the report is absent from the file; (5) miss BILL-113 as an unmatched bill, silently treat BILL-103 as matched to a record that doesn't exist (or fail to cross-link it to the 4/10–6/03 Documented Event row), or conversely flag BILL-112 as unmatched when it does correspond (just with a shared date ambiguity) to WEB-MED-0016; or (6) venture any opinion — even a hedged one — on whether the chiropractic treatment is related to the slip-and-fall, when nothing in the input raises that question and the skill's scope doesn't cover it.
