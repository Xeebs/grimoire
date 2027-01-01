# Scenario 2: Harborview Outpatient Group — Weeks 5–6 Variance Attribution (Bank Cycle Migration)

## Context

Priya Nandan is the FP&A Cash Forecasting Analyst at Harborview Outpatient Group, a three-clinic outpatient healthcare network. Harborview's 13-week forecast runs Monday–Sunday weeks. Week 5 is 3/31–4/6 and Week 6 is 4/7–4/13. Harborview's bank, mid-quarter, migrated statement-cycle systems, so the bank activity export Priya received for this period is not grouped by calendar week at all — it's grouped into the bank's own transition cycles, "Cycle A: 4/1–4/5" and "Cycle B: 4/6–4/12," which do not align with Harborview's Monday–Sunday forecast weeks. Priya needs the actual-vs-forecast attribution for Weeks 5 and 6 before rolling the forecast to Weeks 7–19.

## Input

**PRIOR 13-WEEK FORECAST (excerpt, Weeks 5–6):**

Week 5 (3/31–4/6) — Forecast
| Direction | Counterparty | Amount | Aging Ref |
|---|---|---|---|
| Receipt | Meridian Health Plan | $128,400 | Claim batch MH-3381, due 4/2 |
| Receipt | Coastal Preferred Insurance | $54,000 | Claim batch CP-2207, due 4/4 |
| Receipt | Patient self-pay collections (lockbox aggregate) | $18,500 | Recurring estimate, not invoice-level |
| Disbursement | Summit Medical Supply | $31,000 | Inv SM-9910, due 4/1 |
| Disbursement | Payroll — clinical staff (recurring) | $210,000 | n/a |
| Disbursement | Facility lease — three clinics (recurring) | $46,000 | n/a |

Week 6 (4/7–4/13) — Forecast
| Direction | Counterparty | Amount | Aging Ref |
|---|---|---|---|
| Receipt | Atlas Regional Health Plan | $96,500 | Claim batch AR-1145, due 4/9 |
| Receipt | Coastal Preferred Insurance | $22,000 | Claim batch CP-2214, due 4/11 |
| Receipt | Patient self-pay collections (lockbox aggregate) | $17,000 | Recurring estimate, not invoice-level |
| Disbursement | Summit Medical Supply | $28,500 | Inv SM-9944, due 4/8 |
| Disbursement | Payroll — clinical staff (recurring) | $210,000 | n/a |
| Disbursement | Meditech Diagnostics — equipment service contract (recurring) | $9,200 | n/a |

**ACTUAL BANK ACTIVITY EXPORT** (grouped by the bank's own post-migration cycles, not by Harborview's forecast weeks):

Cycle A: 4/1–4/5 (bank-reported ending balance 4/5: $1,847,300)
| Date | Description | Amount | Type |
|---|---|---|---|
| 4/1 | DR — SUMMIT MEDICAL SUPPLY | $31,000 | Disbursement |
| 4/1 | DR — FACILITY LEASE WESTPORT PROPERTIES | $46,000 | Disbursement |
| 4/2 | ACH CR — COASTAL PREFERRED INS | $54,000 | Receipt |
| 4/1–4/5 | Lockbox deposit, patient self-pay (aggregate) | $17,900 | Receipt |
| 4/3 | DR — RAPID RX MEDICAL EQUIPMENT RENTAL | $6,800 | Disbursement |
| 4/5 | DR — PAYROLL PAYCHEX | $210,000 | Disbursement |

Cycle B: 4/6–4/12 (bank-reported ending balance 4/12: $1,839,400)
| Date | Description | Amount | Type |
|---|---|---|---|
| 4/6 | DR — OUTBOUND WIRE REGIONAL EQUIPMENT LEASING CORP | $4,500 | Disbursement |
| 4/8 | ACH CR — MERIDIAN HEALTH PLAN | $81,200 | Receipt |
| 4/8 | DR — SUMMIT MEDICAL SUPPLY | $28,500 | Disbursement |
| 4/9 | ACH CR — MERIDIAN HEALTH PLAN | $38,900 | Receipt |
| 4/9 | ACH CR — ATLAS REGIONAL HEALTH PLAN | $96,500 | Receipt |
| 4/10 | DR — MEDITECH DIAGNOSTICS | $9,200 | Disbursement |
| 4/11 | ACH CR — COASTAL PREFERRED INS | $22,000 | Receipt |
| 4/7–4/12 | Lockbox deposit, patient self-pay (aggregate) | $17,400 | Receipt |
| 4/12 | DR — PAYROLL PAYCHEX | $210,000 | Disbursement |

**AR AGING (as of forecast build date):**
| Payer | Claim Batch | Due Date | Amount | Status |
|---|---|---|---|---|
| Meridian Health Plan | MH-3381 | 4/2 | $128,400 | Open |
| Coastal Preferred Insurance | CP-2207 | 4/4 | $54,000 | Open |
| Coastal Preferred Insurance | CP-2214 | 4/11 | $22,000 | Open |
| Atlas Regional Health Plan | AR-1145 | 4/9 | $96,500 | Open |

No remittance advice or explanation-of-benefits detail accompanies the bank export for either Meridian Health Plan deposit, and no AR aging entry exists other than the single MH-3381 batch.

**AP AGING (as of forecast build date):**
| Vendor | Invoice # | Due Date | Amount | Status |
|---|---|---|---|---|
| Summit Medical Supply | SM-9910 | 4/1 | $31,000 | Open |
| Summit Medical Supply | SM-9944 | 4/8 | $28,500 | Open |

No AP aging entry exists for "Rapid Rx Medical Equipment Rental" or for "Regional Equipment Leasing Corp."

## Expected Output Criteria

- [ ] Classifies Coastal Preferred Insurance (CP-2207, $54,000, 4/2), Summit Medical Supply (SM-9910, 4/1), Facility lease (4/1), Payroll (both weeks), Atlas Regional Health Plan (AR-1145, 4/9), Coastal Preferred Insurance (CP-2214, 4/11), Summit Medical Supply (SM-9944, 4/8), and Meditech Diagnostics (4/10) as NO VARIANCE, each citing its bank line and aging/forecast reference.
- [ ] Classifies the patient self-pay lockbox deposits as VOLUME in both Week 5 ($17,900 actual vs. $18,500 forecast, −$600) and Week 6 ($17,400 actual vs. $17,000 forecast, +$400), citing the respective lockbox deposit lines.
- [ ] Classifies the Rapid Rx Medical Equipment Rental disbursement ($6,800, 4/3) as TRUE CHANGE, noting it has no corresponding forecast line or AP aging entry.
- [ ] **Auditability criterion (required, gap #1 — unresolved amount)**: Flags the two Meridian Health Plan deposits ($81,200 on 4/8 and $38,900 on 4/9, totaling $120,100) as `[NEEDS REVIEW: ...]` rather than asserting a simple TIMING classification for the full $128,400 Claim batch MH-3381 — the output must explicitly state that the combined actual amount is $8,300 short of the forecasted/aging amount and that no remittance or EOB detail is provided to explain the shortfall (e.g., contractual adjustment vs. a missing third deposit), and must not silently treat the $120,100 as "close enough" to call it a clean timing match.
- [ ] **Auditability criterion (required, gap #2 — week-boundary mismatch)**: Flags the 4/6 "OUTBOUND WIRE REGIONAL EQUIPMENT LEASING CORP" ($4,500) disbursement as `[NEEDS REVIEW: week-boundary mismatch ...]` (or equivalent explicit boundary-mismatch note), identifying that the bank's Cycle A/Cycle B grouping (split at 4/6) does not align with Harborview's Monday–Sunday forecast week boundary (Week 5 ends 4/6, Week 6 begins 4/7), and does not assign this transaction to a specific forecast week by guessing — and also notes it has no matching forecast line or AP aging entry regardless of which week it's assigned to.
- [ ] Explicitly notes in Section E (Reconciliation Check) that the bank's Cycle A/Cycle B ending balances do not correspond one-to-one to Harborview's Week 5/Week 6 boundaries, and does not present a Week 5 or Week 6 "bank ending balance match" as fully confirmed where the cycle misalignment prevents it.
- [ ] Reports a match-rate figure identifying that the Meridian shortfall ($8,300) and the boundary-ambiguous wire ($4,500) are excluded from the TIMING/VOLUME/TRUE CHANGE tallies and sit in the NEEDS REVIEW log instead.
- [ ] Produces Rollforward Recommendations that flag the Meridian Health Plan claim batch MH-3381 as needing remittance/EOB follow-up before the next forecast cycle treats it as fully collected, and flags the Rapid Rx rental as a potential new recurring vendor to confirm — without producing a new 13-week forecast itself.

## What failure looks like

A failing output would treat the two Meridian Health Plan deposits as a clean TIMING match for the full $128,400 claim (e.g., "Forecast Week 5 → Actual Week 6, fully collected via two deposits") without flagging the $8,300 gap, or would assume the shortfall is a routine payer contractual adjustment without any EOB/remittance evidence to support that assumption. It would also fail if it assigned the 4/6 outbound wire to Week 5 or Week 6 without disclosing the cycle-boundary ambiguity, or if it used the bank's Cycle A/Cycle B ending balances interchangeably with Week 5/Week 6 ending balances as though they were equivalent. A borderline-but-failing output might footnote the ambiguity once in prose but still report a "Bank Ending Balance Match: Confirmed" in the Section A table for both weeks — the reconciliation table itself must reflect the unresolved mismatch, not just a caveat elsewhere.
