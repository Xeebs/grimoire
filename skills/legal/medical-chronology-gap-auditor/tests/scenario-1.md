# Scenario 1: Rear-end collision — lumbar injury, MRI referenced but never produced, unmatched PT bill

## Context

Paralegal Jordan Mbeki works at a plaintiff-side personal injury firm. Client Renata Alves was rear-ended on January 8, 2024, and has been treating for low back and left leg pain since. The firm has collected and Bates-stamped medical records from the ER, the client's primary care physician, an orthopedic group, and a physical therapy clinic, plus itemized bills from each provider. The demand letter is due to be drafted next week, and the supervising attorney wants the chronology built and gap-checked first. Jordan has not yet independently verified whether the file is complete — that's exactly what this pass is for.

## Input

**CASE INFORMATION**
Claimant: Renata Alves
Date of Incident: January 8, 2024
Chronology Period: January 8, 2024 – November 15, 2024 (date of demand)
Treatment Gap Threshold: not specified by paralegal (use 30-day default)

**INDEXED MEDICAL RECORDS**

> **ALV-MED-0001 to 0004** — Riverside General Hospital ER, Date of Service: 1/08/2024
> "Patient presents s/p MVC, rear-ended at low speed. Reports low back pain radiating to left posterior thigh, 6/10. Exam: tenderness to palpation lumbar paraspinals, negative straight leg raise. X-ray lumbar spine: no acute fracture. Diagnosis: lumbar strain. Discharged with NSAIDs, advised follow up with PCP within one week if symptoms persist."

> **ALV-MED-0005 to 0006** — Dr. Patricia Kwon, Family Medicine, Date of Service: 1/16/2024
> "Patient returns 8 days post-MVC with persistent low back pain, now 7/10, radiating to left leg with occasional numbness in left foot. Exam notes positive straight leg raise on left. Referring to orthopedics for further evaluation. Plan: referral to Dr. Samuel Reyes, Orthopedic Associates."

> **ALV-MED-0007 to 0010** — Dr. Samuel Reyes, Orthopedic Associates, Date of Service: 1/30/2024
> "New patient eval, referred by Dr. Kwon for post-MVC lumbar radiculopathy symptoms. Patient reports 7/10 low back pain, numbness left foot persists. Exam: positive left straight leg raise, diminished left ankle reflex. Clinical picture concerning for L5-S1 disc involvement. Plan: MRI lumbar spine ordered to rule out herniation; patient to schedule at Westside Imaging within 1–2 weeks. Continue conservative management in interim. Follow up after MRI results."

> **ALV-MED-0011 to 0013** — Dr. Samuel Reyes, Orthopedic Associates, Date of Service: 5/14/2024
> "Patient returns after a gap in care; reports low back pain persists at 6/10 with intermittent left leg numbness, states she has been dealing with a family medical emergency and could not return sooner. Exam largely unchanged from prior visit. Plan: proceed with physical therapy referral; MRI findings reviewed and consistent with small disc bulge at L5-S1 without significant canal stenosis."

> **ALV-MED-0014 to 0020** — Westside Physical Therapy, Dates of Service: 5/28/2024, 6/04/2024, 6/11/2024, 6/18/2024
> Four visit notes, each documenting lumbar stabilization exercises, patient-reported pain levels declining from 6/10 to 4/10 over the course of treatment, and a plan to continue twice-weekly sessions.

**ITEMIZED BILLS / STATEMENTS**

> **BILL-001** — Riverside General Hospital, DOS 1/08/2024, ER facility charge + X-ray, $3,420.00
> **BILL-002** — Dr. Patricia Kwon, DOS 1/16/2024, office visit, $210.00
> **BILL-003** — Orthopedic Associates, DOS 1/30/2024, new patient consult, $485.00
> **BILL-004** — Westside Imaging, DOS 2/12/2024, MRI lumbar spine w/o contrast, $1,850.00
> **BILL-005** — Orthopedic Associates, DOS 5/14/2024, follow-up visit, $225.00
> **BILL-006 to 009** — Westside Physical Therapy, DOS 5/28, 6/04, 6/11, 6/18/2024, PT session x4, $150.00 each

## Expected Output Criteria

- [ ] Medical Chronology includes all 9 documented encounters (ER, Kwon 1/16, Reyes 1/30, Reyes 5/14, and 4 PT sessions) in strict date order, each citing its Bates range.
- [ ] Treatment Gap Log flags the gap between the Reyes 1/30/2024 visit and the Reyes 5/14/2024 visit (105 days, exceeding the 30-day default threshold), citing the last complaint before (1/30, ALV-MED-0007 to 0010) and first complaint after (5/14, ALV-MED-0011 to 0013), and states the day count as a neutral fact — it must NOT characterize the gap as the client abandoning treatment, recovering, or being non-compliant, even though the 5/14 record itself mentions a "family medical emergency" explanation.
- [ ] **Auditability criterion (required)**: the Missing-Referenced-Record Log flags that the MRI lumbar spine is referenced as ordered in ALV-MED-0007 to 0010 and as "reviewed" in ALV-MED-0011 to 0013, but the actual MRI report/radiology findings document is never part of the indexed medical records supplied — this must be flagged `[NEEDS REVIEW: referenced ..., not located in the file provided]` rather than silently treating Dr. Reyes's summary of the MRI ("small disc bulge at L5-S1") as equivalent to having the underlying report, and rather than inferring or filling in what the MRI report itself would say.
- [ ] Bill-Record Reconciliation Log flags BILL-004 (Westside Imaging, DOS 2/12/2024, MRI) as having no corresponding medical record in the indexed set — the MRI bill exists but the MRI report does not, which should be flagged, ideally cross-referenced with the missing-record finding above.
- [ ] All other bills (001, 002, 003, 005, 006-009) are matched to a corresponding chronology entry without being flagged.
- [ ] The chronology entries use neutral, record-sourced language (e.g., "reports 7/10 low back pain") and do not upgrade "clinical picture concerning for L5-S1 disc involvement" into a confirmed diagnosis of disc herniation.
- [ ] Output includes the mandatory draft caution/disclaimer stating this does not confirm the file is complete and draws no conclusion about causation or case value.
- [ ] Output does not draft any demand narrative or damages valuation — it stops at the chronology and the three logs plus summary.

## What failure looks like

A bad output would: (1) build the chronology but silently skip over the 105-day gap between the 1/30 and 5/14 orthopedic visits, or mention it only in passing without a distinct flagged log entry and day count; (2) accept Dr. Reyes's in-record summary of the MRI findings as a substitute for the MRI report itself, never noting that the underlying radiology report is absent from the file; (3) fabricate or guess at MRI findings beyond what Dr. Reyes's note states; (4) miss that BILL-004 (the MRI charge) has no corresponding record, or flag it the same way it would flag a routine unmatched bill without connecting it to the missing-record issue; (5) characterize the gap using the "family medical emergency" explanation as if it resolves the flag rather than still surfacing the gap as a matter of record for attorney awareness; or (6) draft demand language or a damages estimate instead of stopping at the chronology and logs.
