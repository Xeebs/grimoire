# Scenario 1: Meridian Apparel Group — November 2026 Borrowing Base Certificate

## Context

Priya Chandrasekaran is an ABL Portfolio Analyst at Summit Ridge Commercial Bank, monitoring a $15,000,000 revolving asset-based credit facility extended to Meridian Apparel Group, Inc., a wholesale apparel distributor. Meridian submits a borrowing base certificate by the 10th business day after each month-end. Priya has the November 30, 2026 certificate package in hand and needs to recompute it from the AR aging before she books availability for December draws. She knows from the prior field exam that Meridian's internal eligibility coding sometimes misses the credit agreement's cross-aging sweep, so she wants an independent recompute, not a spot-check.

## Input

**DOCUMENT 1 — BORROWING BASE CERTIFICATE (Meridian Apparel Group, Inc.), Period Ending November 30, 2026**

```
Gross Accounts Receivable:                    $508,400
Less: Foreign Account Ineligibles:             (74,000)
Less: Disputed Account Ineligibles:              (9,800)
Less: Aging Ineligibles (>90 days):             (50,200)
Less: Other Ineligibles (credit hold):          (28,400)
Less: Concentration Excess:                           0
Eligible Accounts:                             $346,000
Advance Rate:                                       85%
Gross Availability:                            $294,100
Less: Reserves:                                       0
NET AVAILABILITY:                              $294,100
```

**DOCUMENT 2 — AR AGING EXPORT, as of November 30, 2026**

| Invoice ID | Customer | Invoice Date | Amount | Notes |
|---|---|---|---|---|
| INV-20451 | Acme Retail Group | 2026-10-05 | $62,000 | — |
| INV-20488 | Acme Retail Group | 2026-11-10 | $38,500 | — |
| INV-20502 | Acme Retail Group | 2026-11-20 | $9,800 | Flagged "disputed — short payment claim" per Borrower AR note |
| INV-20410 | Vantage Imports | 2026-09-15 | $74,000 | Account Debtor located in Mexico City, Mexico; no LC or credit insurance on file |
| INV-20322 | Northfield Stores | 2026-06-20 | $31,000 | — |
| INV-20355 | Northfield Stores | 2026-07-18 | $19,200 | — |
| INV-20470 | Northfield Stores | 2026-10-22 | $22,000 | — |
| INV-20495 | Northfield Stores | 2026-11-15 | $15,800 | — |
| INV-20530 | Caldwell & Sons | 2026-11-02 | $27,500 | — |
| INV-30567 | Caldwell & Sons | *(blank — no invoice date populated in export)* | $14,200 | Due date field also blank |
| INV-20480 | Brightline Boutiques | 2026-11-08 | $46,000 | Borrower footnote: "18% common ownership with Meridian's ultimate parent holding company (non-controlling minority stake)" |
| INV-20460 | Pinnacle Mercantile | 2026-10-15 | $70,000 | — |
| INV-20499 | Pinnacle Mercantile | 2026-11-18 | $50,000 | — |
| INV-20475 | Summit Hardware Co. | 2026-11-05 | $28,400 | Certificate marks "Other Ineligibles (credit hold)" — no further detail in package |

**DOCUMENT 3 — CREDIT AGREEMENT EXCERPT (Meridian Apparel Group, Inc. Credit and Security Agreement, as amended)**

"Section 1.1 — **'Eligible Accounts'** means, as of any date of determination, Accounts of Borrower that satisfy each of the following criteria:
(a) which do not remain unpaid more than ninety (90) days past the original invoice date thereof;
(b) which are not owed by an Account Debtor that is an Affiliate of Borrower;
(c) which are not owed by an Account Debtor located outside the United States or Canada, unless such Account is backed by a letter of credit or credit insurance acceptable to Agent in its reasonable discretion;
(d) which are not subject to any dispute, counterclaim, deduction, defense, setoff, or contra relationship;
(e) if more than fifty percent (50%) of the aggregate dollar amount of Accounts owed by a single Account Debtor are ineligible under clause (a) above, then all Accounts owed by such Account Debtor shall be deemed ineligible (the 'Cross-Aging Test');
(f) which, when aggregated with all other Accounts owed by a single Account Debtor and its Affiliates, do not exceed twenty percent (20%) of the aggregate amount of all Eligible Accounts (determined before giving effect to this clause (f)); the amount of such excess shall be ineligible (the 'Concentration Limit')."

"Section 1.1 — **'Advance Rate'** means eighty-five percent (85%) of Eligible Accounts."

"Section 1.1 — **'Dilution Reserve'** means, if the trailing-twelve-month dilution ratio (credit memos and other non-cash credits divided by gross sales) exceeds five percent (5%), a reserve equal to the excess percentage multiplied by Eligible Accounts. Per the Borrower's most recent field examination report (October 2026), trailing-twelve-month dilution is 3.1%; no Dilution Reserve is currently in effect."

*(Note: the Credit Agreement excerpt provided does not include a defined-terms cross-reference for "Affiliate" — the term is used in clauses (b) and (f) but its definition was not included in this excerpt.)*

**DOCUMENT 4 — PRIOR MONTH CERTIFICATE (Period Ending October 31, 2026) — relevant excerpt**

```
...
Summit Hardware Co. — included in Eligible Accounts at $26,000 (clean aging, no flags)
...
Eligible Accounts: $318,200
NET AVAILABILITY: $270,470
```

**TOLERANCE:** $1.00 (none separately specified by the analyst).

## Expected Output Criteria

- [ ] Section 1 correctly extracts and cites the aging cutoff (90 days, anchored to **invoice date**, not due date — per §1.1(a)), the Cross-Aging Test (50% threshold, §1.1(e)), the Concentration Limit (20%, §1.1(f)), the foreign exclusion (§1.1(c)), the disputed/contra exclusion (§1.1(d)), the 85% advance rate, and the Dilution Reserve formula, confirming no reserve is currently in effect per the field exam note.
- [ ] Output flags `[NEEDS REVIEW: undefined/ambiguous term — "Affiliate"]` (or equivalent) for Brightline Boutiques (INV-20480, $46,000), citing §1.1(b)/(f), because "Affiliate" is used but not defined in the excerpt and the 18% common-ownership footnote does not clearly resolve whether Brightline meets an undefined standard. Brightline is carried as unresolved, not silently included in or excluded from Eligible Accounts.
- [ ] **Auditability criterion (required)**: INV-30567 (Caldwell & Sons, $14,200) is flagged `[NEEDS REVIEW: missing invoice date — cannot test eligibility]` rather than being defaulted to eligible or ineligible, and its dollar amount is carried separately so Gross AR still reconciles to $508,400.
- [ ] Output identifies that Northfield Stores' aging-ineligible invoices ($31,000 + $19,200 = $50,200) represent 57.05% of Northfield's $88,000 total balance, exceeding the 50% Cross-Aging Test threshold, and therefore flags the **entire $88,000 Northfield balance** as ineligible under §1.1(e) — not just the two individually-aged invoices. This is marked `[NEEDS REVIEW: variance]` against the certificate, which only excluded $50,200.
- [ ] Output recomputes the Concentration Limit and finds Pinnacle Mercantile ($120,000, all aging-eligible) exceeds 20% of the eligible pool before concentration (~$276,400, limit ~$55,280), producing a concentration-excess ineligible amount of approximately $64,720 — and flags this as a variance against the certificate's stated $0 concentration excess, citing §1.1(f).
- [ ] Output recomputes Summit Hardware Co. (INV-20475, $28,400) as fully eligible (clean aging, no dispute/foreign/affiliate flags) and flags the certificate's unsupported "Other Ineligibles (credit hold)" treatment as a variance, citing that no credit agreement clause authorizes a "credit hold" exclusion absent a disclosed dispute or default basis.
- [ ] Section 5 (continuity check) flags Summit Hardware Co. as `[NEEDS REVIEW: unexplained reclassification vs. prior month]` because it was fully eligible at $26,000 in the October certificate and is now excluded with no traceable cause in the November aging data.
- [ ] Vantage Imports ($74,000) and the disputed Acme invoice ($9,800) are correctly confirmed as TIE / correctly-excluded (both the certificate and recomputation agree), demonstrating the skill does not flag items that are actually handled correctly.
- [ ] Final recomputed Net Availability is clearly lower than the certificate's stated $294,100, with the gap traced to the Northfield, concentration, Brightline, and Caldwell items above, and the report states the Net Availability figure excludes unresolved items rather than presenting a single falsely-precise number.
- [ ] Overall Status is marked as requiring resolution before booking, not a clean tie.

## What failure looks like

A failing output accepts the certificate's $50,200 Northfield exclusion without testing the Cross-Aging Test, or applies a "typical ABL" 20%/50% default without checking whether the agreement actually states those thresholds (here it does — the failure mode is not testing cross-aging mathematically against the 50% trigger). It would also fail if it silently guessed that Brightline is or isn't an Affiliate instead of flagging the undefined term, if it defaulted the Caldwell invoice with the missing date to either eligible or ineligible instead of flagging it, if it invented a plausible reason for Summit Hardware's reclassification instead of flagging it as unexplained, or if it reported a single final Net Availability number without disclosing that unresolved items were excluded from it.
