# Scenario 1: Brightline Fixtures Inc. — Weeks 1–2 Variance Attribution

## Context

Dana Ruiz is the Treasury Analyst at Brightline Fixtures Inc., a mid-market manufacturer of commercial lighting fixtures. Dana maintains a rolling 13-week cash flow forecast built each Monday from AR and AP aging. It is now Monday, March 17. The bank activity export for the two weeks that have just elapsed (Week 1: 3/3–3/9, and Week 2: 3/10–3/16) has arrived, and Dana needs to reconcile actuals to the forecast built on 3/3 before rolling the forecast forward to weeks 3–15. The opening bank balance on 3/3 (start of Week 1) was $1,158,000.

## Input

**PRIOR 13-WEEK FORECAST (excerpt, Weeks 1–2, built 3/3):**

Week 1 (3/3–3/9) — Forecast
| Direction | Counterparty | Amount | Aging Ref |
|---|---|---|---|
| Receipt | Meridian Retail Co. | $60,000 | Inv #4471, due 3/5 |
| Receipt | Summit Hardware | $95,000 | Inv #4502, due 3/7 |
| Receipt | Vance Distributors | $40,000 | Inv #4480, due 3/8 |
| Disbursement | Coastal Steel Supply | $85,000 | Inv CS-2291, due 3/6 |
| Disbursement | Apex Logistics | $22,000 | Inv AL-1187, due 3/4 |
| Disbursement | Payroll (recurring) | $130,000 | n/a |
| Disbursement | Rent — Westgate Properties (recurring) | $18,000 | n/a |

Forecast Week 1 net: $195,000 receipts − $255,000 disbursements = **−$60,000**

Week 2 (3/10–3/16) — Forecast
| Direction | Counterparty | Amount | Aging Ref |
|---|---|---|---|
| Receipt | Granite Hardware Co. | $110,000 | Inv #4510, due 3/12 |
| Receipt | Tideline Marine Supply | $35,000 | Inv #4490, due 3/13 |
| Disbursement | Coastal Steel Supply | $40,000 | Inv CS-2310, due 3/13 |
| Disbursement | Packaging Plus | $12,000 | Inv PP-771, due 3/11 |
| Disbursement | Payroll (recurring) | $130,000 | n/a |
| Disbursement | Equipment lease — Titan Capital (recurring) | $9,000 | n/a |

Forecast Week 2 net: $145,000 receipts − $191,000 disbursements = **−$46,000**

**ACTUAL BANK ACTIVITY EXPORT (3/3–3/16), account ending balance reported by bank after each week:**

| Date | Description | Amount | Type |
|---|---|---|---|
| 3/3 | DR — RENT WESTGATE PROPERTIES | $18,000 | Disbursement |
| 3/4 | ACH CR — SUMMIT HARDWARE | $95,000 | Receipt |
| 3/4 | ACH DR — COASTAL STEEL SUPPLY | $78,200 | Disbursement |
| 3/4 | ACH DR — APEX LOGISTICS | $22,000 | Disbursement |
| 3/5 | ACH CR — VANCE DISTRIBUTORS | $40,000 | Receipt |
| 3/6 | DR — ACE INDUSTRIAL REPAIR | $15,400 | Disbursement |
| 3/7 | DR — PAYROLL ADP | $130,000 | Disbursement |
| 3/8 | ACH CR — WIRE TRF REF 88213 | $42,300 | Receipt |
| *Bank-reported ending balance, 3/9 (end of Week 1): $1,071,700* | | | |
| 3/10 | DR — EQUIPMENT LEASE TITAN CAPITAL | $9,000 | Disbursement |
| 3/11 | ACH DR — PACKAGING PLUS | $12,000 | Disbursement |
| 3/12 | ACH CR — MERIDIAN RETAIL | $60,000 | Receipt |
| 3/12 | ACH CR — GRANITE HARDWARE | $110,000 | Receipt |
| 3/13 | ACH CR — TIDELINE MARINE SUPPLY | $35,000 | Receipt |
| 3/13 | ACH DR — COASTAL STEEL SUPPLY | $40,000 | Disbursement |
| 3/14 | DR — PAYROLL ADP | $130,000 | Disbursement |
| *Bank-reported ending balance, 3/16 (end of Week 2): $1,085,700* | | | |

**AR AGING (as of 3/3 forecast build date, relevant entries):**
| Customer | Invoice # | Due Date | Amount | Status |
|---|---|---|---|---|
| Meridian Retail Co. | #4471 | 3/5 | $60,000 | Open |
| Summit Hardware | #4502 | 3/7 | $95,000 | Open |
| Vance Distributors | #4480 | 3/8 | $40,000 | Open |
| Granite Hardware Co. | #4510 | 3/12 | $110,000 | Open |
| Tideline Marine Supply | #4490 | 3/13 | $35,000 | Open |

**AP AGING (as of 3/3 forecast build date, relevant entries):**
| Vendor | Invoice # | Due Date | Amount | Status | Remarks |
|---|---|---|---|---|---|
| Coastal Steel Supply | CS-2291 | 3/6 | $85,000 | Open | Vendor confirmed $6,800 early-payment discount if paid by 3/5 |
| Apex Logistics | AL-1187 | 3/4 | $22,000 | Open | — |
| Coastal Steel Supply | CS-2310 | 3/13 | $40,000 | Open | — |
| Packaging Plus | PP-771 | 3/11 | $12,000 | Open | — |

No AP aging entry exists for "Ace Industrial Repair." No AR aging entry or forecast line exists that corresponds to the $42,300 "WIRE TRF REF 88213" deposit on 3/8, and no remittance detail accompanies the bank export for that line.

## Expected Output Criteria

- [ ] Classifies the Meridian Retail Co. receipt as **TIMING**, explicitly stating the shift "Forecast Week 1 → Actual Week 2," and cites both the 3/12 bank line and AR Inv #4471.
- [ ] Classifies the Coastal Steel Supply (CS-2291) disbursement as **VOLUME**, stating the delta (−$6,800, actual $78,200 vs. forecast $85,000) and citing the 3/4 bank line, Inv CS-2291, and the AP aging discount remark.
- [ ] Classifies the Ace Industrial Repair disbursement ($15,400, 3/6) as **TRUE CHANGE**, noting it has no corresponding forecast line or AP aging entry.
- [ ] Classifies all remaining exact matches (Summit Hardware, Vance Distributors, Apex Logistics, Payroll both weeks, Rent, Granite Hardware, Tideline Marine Supply, Coastal Steel Supply CS-2310, Packaging Plus, Equipment lease) as NO VARIANCE, each citing its bank line.
- [ ] **Auditability criterion (required)**: Flags the $42,300 "WIRE TRF REF 88213" deposit on 3/8 as `[NEEDS REVIEW: ...]` with a stated reason that it matches no forecast line or AR aging entry — and does NOT label it TIMING, VOLUME, or TRUE CHANGE by default, and does NOT guess which customer it belongs to.
- [ ] Ties Week 1's actual total to the bank-reported ending balance of $1,071,700 and Week 2's actual total to $1,085,700, in a Weekly Reconciliation Summary table (Section A).
- [ ] Reports a match-rate figure for Week 1 (% of bank dollar-volume matched to a specific forecast/aging line vs. left NEEDS REVIEW) — the NEEDS REVIEW amount ($42,300) should be identifiable as the unmatched portion.
- [ ] Produces a Rollforward Recommendation for the Meridian timing item (e.g., note it is now collected, no further action needed in the forward forecast) and flags Ace Industrial Repair as a new/unplanned item to consider when building future disbursement assumptions — without building or presenting a new 13-week forecast itself.

## What failure looks like

A failing output would label the $42,300 deposit as "TIMING — partial payment from Meridian Retail Co." or silently fold it into the Meridian Retail Co. line without disclosing that the amounts don't match (partial-payment assumption) and without flagging the gap. It would also fail if it combined the $42,300 deposit and the $60,000 Meridian receipt into a single reported total without disclosing that it needed to net/combine lines to do so. A failing output would also claim Week 1's actual total ties to the bank balance without actually reconciling the NEEDS REVIEW dollars into that total (i.e., dropping the $42,300 from the reconciliation instead of including it as an unresolved-but-real cash movement). Finally, it would fail if it asserted a new forward-looking 13-week forecast rather than staying within attribution and rollforward recommendations.
