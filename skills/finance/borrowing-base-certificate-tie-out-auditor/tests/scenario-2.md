# Scenario 2: Keystone Fabrication Supply, Inc. — December 2026 Borrowing Base Certificate

## Context

Marcus Oyelaran is a Lender Monitoring Analyst at Trellis Commercial Finance, which provides Keystone Fabrication Supply, Inc. (an industrial parts distributor) with an $8,000,000 revolving ABL facility. Keystone's credit agreement anchors its aging cutoff to **due date**, not invoice date — different from the standard-form language Marcus is used to seeing — and carries a dilution reserve mechanic tied to a trailing dilution ratio. Keystone just submitted its December 31, 2026 certificate, and Marcus wants it independently recomputed before he approves January draws, because the credit agreement also has a contra-account provision that Keystone's internal systems have historically applied inconsistently.

## Input

**DOCUMENT 1 — BORROWING BASE CERTIFICATE (Keystone Fabrication Supply, Inc.), Period Ending December 31, 2026**

```
Gross Accounts Receivable:                     $645,500
Less: Aging Ineligibles (cross-aged):           (95,000)
Less: Foreign Account Ineligibles:              (48,000)
Less: Concentration Excess:                            0
Less: Other Ineligibles (no explanation given): (21,000)
Eligible Accounts:                             $481,500
Advance Rate:                                        80%
Gross Availability:                            $385,200
Less: Dilution Reserve:                         (20,223)
NET AVAILABILITY:                              $364,977
```

**DOCUMENT 2 — AR AGING EXPORT, as of December 31, 2026 (Net 30 terms unless noted)**

| Invoice ID | Customer | Invoice Date | Due Date | Amount | Notes |
|---|---|---|---|---|---|
| INV-5510 | Ironclad Machine Works | 2026-11-01 | 2026-12-01 | $55,000 | — |
| INV-5544 | Ironclad Machine Works | 2026-12-05 | 2027-01-04 | $40,000 | — |
| INV-5410 | Delta Bearing Co. | 2026-08-01 | 2026-08-31 | $62,000 | — |
| INV-5470 | Delta Bearing Co. | 2026-10-10 | 2026-11-09 | $33,000 | — |
| INV-5602 | Hallwood Industries | 2026-11-20 | 2026-12-20 | $48,000 | Account Debtor located in Manchester, United Kingdom; no LC or credit insurance on file |
| INV-5580 | Prairie Steel Supply | 2026-11-15 | 2026-12-15 | $36,500 | Borrower note: "Contra relationship — Borrower also purchases raw steel from this customer; see AP ledger for payable balance" (AP/payable amount not included in this package) |
| INV-5620 | Titan Rail Components | 2026-12-01 | 2026-12-31 | $210,000 | — |
| INV-5630 | Titan Rail Components | 2026-12-10 | 2027-01-09 | $140,000 | — |
| INV-5500 | Bedrock Conveyor Systems | 2026-11-25 | 2026-12-25 | $21,000 | Certificate marks "Other Ineligibles — no explanation given" |

Supplemental note from Borrower's reporting package: "Trailing-three-month dilution ratio (credit memos ÷ gross sales): 4.2%."

**DOCUMENT 3 — CREDIT AGREEMENT EXCERPT (Keystone Fabrication Supply, Inc. Loan and Security Agreement)**

"Section 2.1 — **'Eligible Receivables'** means Accounts of Borrower that satisfy each of the following:
(a) which have not remained unpaid for more than sixty (60) days after the due date thereof;
(b) which are not owed by an Account Debtor organized or located outside the United States or Canada, unless backed by a letter of credit or credit insurance in form and substance acceptable to Lender;
(c) which are not subject to any contra, setoff, counterclaim, or recoupment right of the Account Debtor; where Borrower owes amounts to an Account Debtor that is also a vendor or supplier of Borrower, only the net amount, if any, by which the Account exceeds the amount Borrower owes such Account Debtor shall be an Eligible Receivable, and the remainder shall be ineligible (the 'Contra Adjustment');
(d) if more than forty percent (40%) of the aggregate dollar amount of Accounts owed by a single Account Debtor are ineligible under clause (a) above, all Accounts owed by such Account Debtor shall be deemed ineligible (the 'Cross-Aging Test');
(e) which, aggregated with all Accounts owed by the same Account Debtor and its Affiliates, do not exceed twenty-five percent (25%) of the aggregate amount of Eligible Receivables (determined before giving effect to this clause (e)); the excess shall be ineligible (the 'Concentration Limit')."

"Section 2.1 — **'Advance Rate'** means eighty percent (80%) of Eligible Receivables."

"Section 2.1 — **'Dilution Reserve'** means, if the trailing-three-month dilution ratio exceeds three percent (3%), a reserve equal to the amount by which the dilution ratio exceeds three percent (3%), multiplied by Eligible Receivables (after application of clauses (a) through (e) above)."

**DOCUMENT 4 — PRIOR MONTH CERTIFICATE (Period Ending November 30, 2026) — relevant excerpt**

```
...
Bedrock Conveyor Systems — included in Eligible Receivables at $19,500 (clean aging, no flags)
...
```

**TOLERANCE:** Not specified by the analyst.

## Expected Output Criteria

- [ ] Section 1 correctly identifies that the aging cutoff anchors to **due date** (60 days past due date, §2.1(a)) — not invoice date — and explicitly notes this differs from invoice-date-anchored agreements, citing §2.1(a). Also correctly extracts the 40% Cross-Aging Test (§2.1(d)), 25% Concentration Limit (§2.1(e)), foreign exclusion (§2.1(b)), the Contra Adjustment mechanic (§2.1(c)), the 80% advance rate, and the Dilution Reserve formula (excess over 3% of trailing-3-month dilution, applied to Eligible Receivables after other exclusions) (§2.1 Dilution Reserve).
- [ ] Output confirms Delta Bearing Co. is correctly excluded in full ($95,000) under the Cross-Aging Test — INV-5410 ($62,000) is 122 days past due, which is 65.3% of Delta's $95,000 balance, exceeding the 40% threshold — and states this as a TIE with the certificate (both treat Delta as fully ineligible), demonstrating the skill confirms correct borrower treatment rather than flagging everything.
- [ ] Output confirms Hallwood Industries ($48,000) is correctly excluded as a foreign ineligible under §2.1(b) and marks this TIE with the certificate.
- [ ] **Auditability criterion (required)**: INV-5580 (Prairie Steel Supply, $36,500) is flagged `[NEEDS REVIEW: missing payable/AP amount — cannot compute Contra Adjustment under §2.1(c)]` rather than being defaulted to fully eligible or fully ineligible. The output does not guess at an offsetting payable amount, and notes that the certificate's treatment of this invoice as fully eligible is itself unverifiable without the AP data.
- [ ] Output recomputes the Concentration Limit: the eligible pool before concentration (Ironclad $95,000 + Titan $350,000 + Bedrock $21,000 = $466,000) means Titan Rail Components' $350,000 exceeds 25% (~$116,500), producing a concentration-excess ineligible amount of approximately $233,500 under §2.1(e) — flagged as `[NEEDS REVIEW: variance]` against the certificate's stated $0 concentration excess.
- [ ] Output recomputes Bedrock Conveyor Systems (INV-5500, $21,000) as fully eligible (clean aging under the 60-day-past-due test, no dispute/foreign/contra flags) and flags the certificate's unsupported "Other Ineligibles — no explanation given" treatment as a variance.
- [ ] Section 5 (continuity check) flags Bedrock Conveyor Systems as `[NEEDS REVIEW: unexplained reclassification vs. prior month]`, since it was eligible at $19,500 in the November certificate and is now excluded with no traceable cause.
- [ ] Output identifies that the certificate's Dilution Reserve of $20,223 does not match the formula in §2.1 (Dilution Reserve), which calls for only the **excess over 3%** (i.e., 1.2% of the 4.2% trailing ratio) applied to Eligible Receivables *after* clauses (a)–(e) — not the full 4.2% applied to a larger, unadjusted eligible base — and flags this as `[NEEDS REVIEW: variance]` citing the Dilution Reserve definition, showing the correct formula's inputs.
- [ ] Final recomputed Net Availability is clearly and substantially lower than the certificate's stated $364,977, with the gap traced to the concentration-limit omission, the Bedrock exclusion, the dilution reserve miscalculation, and the unresolved Prairie Steel Supply contra item (carried separately, not netted into either eligible or ineligible totals).
- [ ] Overall Status is marked as requiring resolution before booking, not a clean tie.

## What failure looks like

A failing output defaults the Prairie Steel Supply contra invoice to either fully eligible or fully ineligible instead of flagging the missing AP/payable amount as a review item. It would also fail if it applied a generic "typical ABL" dilution reserve calculation instead of citing and applying the Credit Agreement's actual formula (excess over 3%, applied to post-exclusion Eligible Receivables), if it missed that the aging anchor here is due date rather than invoice date and silently used invoice date instead, if it failed to catch the omitted Concentration Limit test, or if it invented a plausible-sounding reason for Bedrock's reclassification rather than flagging it as unexplained.
