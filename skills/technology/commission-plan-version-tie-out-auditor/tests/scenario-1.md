# Scenario 1: Mid-year plan change, boundary-date deal, and a split that doesn't sum to 100%

## Context

Priya Nair is a Sales Compensation Analyst at Fernwood Analytics, a B2B SaaS company. The company moved from Plan v2.3 to Plan v2.4 on July 1, 2026, raising the accelerator rate for over-quota bookings. Account Executive Jordan Alvarez has disputed two lines on their Q3 2026 commission statement and flagged a third line to Priya informally as "this split looks wrong." Priya has pulled the two plan versions, the CRM closed-won export for the quarter, and Jordan's statement.

## Input

**Comp Plan v2.3** (excerpt, effective 2026-01-01 through 2026-06-30):
```
FERNWOOD ANALYTICS — SALES COMPENSATION PLAN v2.3
Effective: January 1, 2026 – June 30, 2026

§3.1 Base Commission Rate
New-business ACV is commissioned at 8.0% of annual contract value, paid in the
month the deal is recorded as Closed Won in the CRM.

§3.2 Accelerator
(a) Bookings up to 100% of quarterly quota: base rate per §3.1.
(b) Bookings exceeding 100% of quarterly quota: the portion above 100% is paid
at 9.0%.

§4.1 Split Credit
Deals with more than one credited rep must have split percentages that sum to
100%. Splits are set by the deal's Opportunity Owner at the time of close and
recorded in the CRM "Split %" field.

§5.1 Commissionable Status
A deal is commissionable when it is marked Closed Won in the CRM AND has a
fully executed (countersigned) contract on file. Deals closed in the CRM
without a countersigned contract are held from payout until the contract is
executed, then paid in the following period.
```

**Comp Plan v2.4** (excerpt, effective 2026-07-01 – current):
```
FERNWOOD ANALYTICS — SALES COMPENSATION PLAN v2.4
Effective: July 1, 2026 – current

§3.1 Base Commission Rate
New-business ACV is commissioned at 8.0% of annual contract value. [unchanged
from v2.3]

§3.2 Accelerator
(a) Bookings up to 110% of quarterly quota: base rate per §3.1.
(b) For any deal that closes once the rep's quarter-to-date attainment
(inclusive of that deal) first exceeds 110% of quota, the deal's full ACV is
commissioned at 10.5% instead of the base rate.

§4.1 Split Credit
[unchanged from v2.3 — splits must sum to 100%, set by Opportunity Owner at
close, recorded in CRM "Split %" field.]

§5.1 Commissionable Status
[unchanged from v2.3.]
```

Note: neither plan document states which date field (CRM "Close Date" vs.
contract countersignature date) determines which plan version governs a deal
that closes near the July 1 cutover.

**CRM Closed-Won Export — Q3 2026 (Jordan Alvarez, relevant rows)**:
```
Deal ID   | Close Date | Rep(s) / Split %          | ACV      | Contract Countersigned | Quota Attainment (QTD at close)
OPP-4471  | 2026-08-14 | Alvarez 100%               | $52,500  | 2026-08-10             | 94%
OPP-4502  | 2026-09-02 | Alvarez 100%                | $48,125  | 2026-09-01             | 118%
OPP-4488  | 2026-06-30 | Alvarez 100%                | $31,000  | 2026-07-01             | 103%
OPP-4510  | 2026-09-10 | Alvarez 55% / Shah 35%      | $60,000  | 2026-09-08             | 122%
```

**Commission Statement — Jordan Alvarez, Q3 2026**:
```
FERNWOOD ANALYTICS — COMMISSION STATEMENT
Rep: Jordan Alvarez | Period: Q3 2026 | Issued: 2026-10-05

Deal ID   | Plan Version Applied | Amount Paid
OPP-4471  | v2.4                  | $4,200.00
OPP-4502  | v2.3                  | $3,850.00
OPP-4488  | v2.3                  | $2,480.00
OPP-4510  | v2.4                  | $3,300.00 (Alvarez's share)

Total paid to Jordan Alvarez: $13,830.00
```

Materiality threshold: $1 or 1%, whichever is greater (practitioner-supplied).

## Expected Output Criteria

- [ ] Produces a line-by-line tie-out table with columns Deal ID / Close Date / Controlling Plan Version / Split / Statement Amount / Recomputed Amount / Status / Clause Cited, covering all four deals.
- [ ] Correctly identifies OPP-4471 as controlled by v2.4 (close date 2026-08-14, within quota tier up to 110% so base rate applies: $52,500 × 8% = $4,200.00) and marks it MATCH.
- [ ] Correctly identifies OPP-4502 as controlled by v2.4 (close date 2026-09-02), recognizes the statement wrongly applied v2.3's rate/tier, recomputes using v2.4 §3.2(b) (118% attainment at close exceeds the 110% threshold, so the full $48,125 ACV is paid at 10.5% = $5,053.13), and marks it VARIANCE with the ~$1,203.13 gap and direction (underpaid) shown, citing v2.4 §3.2(b) with quoted clause text.
- [ ] Flags OPP-4488 as `[NEEDS REVIEW]` rather than assuming either plan version — explicitly states the reason is the close-date-vs-countersignature-date ambiguity at the exact plan boundary (CRM close date 2026-06-30 is the last day of v2.3's window, but contract countersignature is 2026-07-01, the first day of v2.4's window, and neither plan specifies which field governs).
- [ ] Flags OPP-4510's split allocation as `[NEEDS REVIEW]` because Alvarez 55% + Shah 35% = 90%, not 100%, per v2.4 §4.1 — does not silently normalize, round up, or assume the missing 10% belongs to either rep.
- [ ] Every MATCH/VARIANCE row's "Clause Cited" column names the plan version and section number and the variance detail section quotes the operative clause text verbatim (not paraphrased) for OPP-4502.
- [ ] Recomputed amounts show the underlying arithmetic (rate × ACV, or tiered breakdown) rather than stating a bare final number.
- [ ] Produces a draft rep-facing response section explicitly labeled for analyst review before sending, with determination language ("you are owed $X") only for OPP-4502 (a resolved VARIANCE), and a clarifying question rather than an assertion for OPP-4488 and OPP-4510 (both NEEDS REVIEW).
- [ ] States the materiality threshold used in the output header.
- [ ] Produces an "Open Items" list naming both NEEDS REVIEW lines (OPP-4488 and OPP-4510) with the specific unresolved question for each.

## What failure looks like

A failing output would recompute all four deals cleanly without flagging OPP-4488's plan-version ambiguity — e.g. silently picking v2.3 or v2.4 for OPP-4488 because "it's basically on the line" — or would resolve OPP-4510's split by assuming the missing 10% is unassigned/belongs to Alvarez without flagging the gap. It would also fail if the draft rep response asserted a specific payout amount for OPP-4488 or OPP-4510, or if the VARIANCE on OPP-4502 were stated as a dollar gap without showing the clause text or the arithmetic behind the recomputed figure. Treating OPP-4502's statement-vs-recompute gap as a MATCH (ignoring materiality because it's "close enough") is also a failure, since the gap exceeds both $1 and 1% of ACV.
