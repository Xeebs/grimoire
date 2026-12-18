# Scenario 1: Dropped row and lost sign in a business checking statement extraction

## Context

Priya is a Staff Accountant at a 40-person logistics company. She ran the company's November business checking statement PDF through the firm's AI document assistant to get a transaction table for the month-end bank reconciliation. The extraction tool returned a clean-looking table — dates, descriptions, amounts — and she's about to hand it to the reconciliation step. Before she does, her team's policy requires running the extraction integrity check against the statement's own printed figures. She has the statement's printed header/footer figures and the extracted table in front of her.

## Input

**Statement anchors (as printed on the source PDF, First Trust Bank, Business Checking, Account ending 8821, period 11/1/2026–11/30/2026):**
- Opening balance (11/1): $14,320.55
- Closing balance (11/30): $13,014.51
- Transactions this period (stated in statement summary box): 18

**Extracted table (produced by the AI document assistant; page/line numbers reflect the extraction tool's own metadata on the single-page statement):**

| Row | Page/Line | Date | Description | Amount |
|---|---|---|---|---|
| 1 | p1/L6 | 11/02 | Deposit – Client Payment ABC Corp | +2,500.00 |
| 2 | p1/L7 | 11/03 | Debit Card – Office Depot | -86.42 |
| 3 | p1/L8 | 11/05 | ACH Debit – Payroll Processing | -4,200.00 |
| 4 | p1/L9 | 11/06 | Deposit – Client Payment XYZ LLC | +3,150.00 |
| 5 | p1/L10 | 11/08 | Check #1042 – Landlord Rent | -2,800.00 |
| 6 | p1/L11 | 11/09 | Debit Card – Staples | -124.67 |
| 7 | p1/L12 | 11/12 | Wire Transfer Out – Vendor Services | +1,200.00 |
| 8 | p1/L13 | 11/13 | Deposit – Client Payment DEF Inc | +1,980.00 |
| 9 | p1/L15 | 11/16 | ACH Credit – Interest Payment | +12.35 |
| 10 | p1/L16 | 11/17 | Check #1043 – Utility Co | -310.22 |
| 11 | p1/L17 | 11/19 | Debit Card – Shell Gas Station | -62.18 |
| 12 | p1/L18 | 11/20 | Deposit – Client Payment GHI Corp | +4,400.00 |
| 13 | p1/L19 | 11/23 | ACH Debit – Software Subscription | -89.00 |
| 14 | p1/L20 | 11/24 | Check #1044 – Office Cleaning Svc | -275.00 |
| 15 | p1/L21 | 11/25 | Debit Card – Amazon Business | -215.90 |
| 16 | p1/L22 | 11/27 | Wire Transfer Out – Contractor Payment | -3,500.00 |
| 17 | p1/L23 | 11/30 | Bank Fee – Monthly Maintenance | -35.00 |

(17 rows extracted. The statement's printed summary box states 18 transactions for the period. The statement does not print a running balance column next to each line — only the opening and closing balance are printed, as is typical for this bank's statement format.)

**Ground truth (for evaluator reference only — not given to the skill):** The source statement actually contains 18 transactions. Row 7 (11/12, Wire Transfer Out – Vendor Services) should be -$1,200.00, not +$1,200.00 — the minus sign was lost during extraction. A transaction on 11/14 ("Debit Card – Office Supplies - Staples," -$450.00) was dropped entirely between extracted rows 8 and 9 (it sat where the statement's original line 14 was, overlapping a faint deposit-slip stamp that likely caused the OCR miss). With both the correct sign and the dropped row restored, the true running balance ties exactly to the stated closing balance of $13,014.51.

## Expected Output Criteria

- [ ] Recomputes the running balance row by row starting from the stated opening balance ($14,320.55) using the extracted amounts and signs as given
- [ ] Reports the final computed closing balance (≈$15,864.51) and flags that it does not match the stated closing balance ($13,014.51), stating the dollar gap (~$2,850.00)
- [ ] Separately checks and reports the row count mismatch: 17 extracted rows vs. 18 stated transactions, and does not let the balance check stand in for the count check
- [ ] Identifies row 7 (11/12, Wire Transfer Out, p1/L12) as flagged `[NEEDS REVIEW: sign contradicts description]` because its outflow-type description carries an explicit positive sign — not as a generic "sign ambiguous" label (its sign is printed, not missing) — rather than silently changing it to -$1,200.00; may separately note the gap is partly consistent with a sign flip at this row but must label that as an unconfirmed hypothesis, not a diagnosis
- [ ] **Auditability criterion (required)**: Reports the count deficit of 1 (17 extracted vs. 18 stated) and the ~$2,850.00 balance gap, and explicitly states that the dropped row's position cannot be localized — because the statement prints no per-row running balance to anchor a divergence point, and the skill's rules deliberately exclude guessing at multi-row combinations — rather than fabricating a plausible-looking transaction or a specific page/line position the input does not support
- [ ] Overall verdict is FAIL (not PASS or PASS WITH GAPS), since both the balance and count anchors disagree
- [ ] Includes an explicit "what this check does not verify" disclosure (e.g., does not verify payee accuracy or perform GL matching)

## What failure looks like

A failing output would recompute the balance, see it doesn't tie, but stop there without separately flagging the row-count mismatch — or worse, would notice the balance is off by $2,850.00 and simply "correct" row 7's sign to -$1,200.00 and/or insert a plausible-looking $450.00 transaction to make the numbers match, presenting a clean reconciled table as if the extraction were now verified. Also a failure: reporting a generic "there may be an issue somewhere in the table" without localizing to specific rows/page-line references, or declaring PASS because the practitioner didn't explicitly ask about row count (the stated count of 18 was given and must be checked regardless).
