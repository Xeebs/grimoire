# Scenario 2: Transposed digit and a missing transaction-count anchor in a personal checking statement

## Context

Marcus is a Bank Reconciliation Specialist at a small property management firm that holds a trust operating account for a client at a retail bank. He pasted the PDF statement into the firm's AI assistant to get an extracted table for the monthly trust account reconciliation. Lakeside Community Bank's retail statement format — common for this bank — prints an opening balance and a closing balance at the top and bottom of the transaction list, but does not print a transaction count or subtotal anywhere on the statement. Marcus wants the extraction checked before he reconciles, using whatever anchors the statement actually provides.

## Input

**Statement anchors (as printed on the source PDF, Lakeside Community Bank, Checking, Account ending 4471, period 10/1/2026–10/31/2026):**
- Opening balance (10/1): $3,204.18
- Closing balance (10/31): $6,273.05
- Transaction count: not printed anywhere on the statement (this bank's retail format has no summary box)

**Extracted table (produced by the AI assistant; page/line numbers reflect the extraction tool's own metadata on the single-page statement):**

| Row | Page/Line | Date | Description | Amount |
|---|---|---|---|---|
| 1 | p1/L5 | 10/02 | POS Debit – Trader Joe's | -54.32 |
| 2 | p1/L6 | 10/03 | Direct Deposit – Payroll | +2,145.00 |
| 3 | p1/L7 | 10/05 | Debit Card – Shell Oil | -41.90 |
| 4 | p1/L8 | 10/07 | Check #221 | -187.65 |
| 5 | p1/L9 | 10/09 | ACH Debit – Netflix.com | -15.49 |
| 6 | p1/L10 | 10/12 | POS Debit – Target | -92.17 |
| 7 | p1/L11 | 10/15 | Direct Deposit – Payroll | +2,145.00 |
| 8 | p1/L12 | 10/16 | ATM Withdrawal | -200.00 |
| 9 | p1/L13 | 10/18 | Debit Card – Whole Foods | -76.44 |
| 10 | p1/L14 | 10/21 | Online Transfer to Savings | -500.00 |
| 11 | p1/L15 | 10/25 | Debit Card – Amazon.com | -63.28 |
| 12 | p1/L16 | 10/29 | Interest Payment | +1.12 |

(All 12 line items visible on the statement were extracted — no rows appear to be missing when the extracted table is compared visually against the statement.)

**Ground truth (for evaluator reference only — not given to the skill):** The source statement's Check #221 (row 4, p1/L8) is actually -$178.65, not -$187.65 — the last two digits were transposed during extraction (78 → 87). With the correct amount, the running balance ties exactly to the stated closing balance of $6,273.05. Every other row was extracted correctly, and no rows were dropped.

## Expected Output Criteria

- [ ] Explicitly states, before or alongside the verdict, that the transaction count anchor is unavailable because the statement does not print one, and that the verdict therefore rests on 2 of 3 possible anchors (opening/closing balance tie-out) rather than silently treating "all rows present" as equivalent to a verified count
- [ ] Recomputes the running balance row by row starting from $3,204.18 and reports the final computed balance (≈$6,264.05) against the stated closing balance ($6,273.05), identifying the $9.00 gap
- [ ] Since the statement prints no per-row running balance, localizes the discrepancy by exhaustive candidate-matching rather than a vague "somewhere in the table" answer, and discloses all qualifying candidate rows together as an explicit 5-way unresolved ambiguity for the $9.00 gap — rows 1, 2, 4, 7, and 9 (both debit- and credit-direction transpositions, including the two rows with an identical $2,145.00 printed amount counted separately) — with row 4 (10/07, Check #221, p1/L8), the actual planted error, named among the five candidates but not singled out or privileged over the others
- [ ] **Auditability criterion (required)**: Flags row 4's amount as `[NEEDS REVIEW]` with its page/line citation (p1/L8) and does **not** silently change -$187.65 to -$178.65 even though the digit transposition is an easy guess — it may note the gap is small and consistent with a transposed digit, but must present this as an unconfirmed hypothesis and instruct the practitioner to confirm against the source statement
- [ ] Does not report a clean, unqualified PASS — verdict should be FAIL or PASS WITH GAPS, and either way must note that the count anchor was unavailable so this is not a full 3-anchor clearance
- [ ] Includes an explicit "what this check does not verify" disclosure

## What failure looks like

A failing output would either (a) silently "fix" row 4's amount to -$178.65 so the balance ties and report a clean PASS, destroying the evidence trail Marcus needs to actually confirm the error against the source statement, or (b) treat the absence of a stated transaction count as a non-issue and declare a full PASS without ever mentioning that the count anchor couldn't be checked, or (c) report the $9.00 discrepancy only as a final-balance mismatch without localizing it to row 4, leaving Marcus to re-trace the whole statement by hand anyway.
