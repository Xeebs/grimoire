# Bank Statement Extraction Integrity Auditor

**Industry**: Finance
**Role**: Staff Accountant / Bank Reconciliation Specialist
**Time saved**: 20–40 minutes per statement versus manually re-tracing a running balance line by line, plus avoids the much larger downstream cost of reconciling against a silently corrupted table (misposted GL entries, variance investigations, re-opened closes).

## What it does

Checks whether a table extracted from a bank statement (by an AI tool, OCR engine, or manual copy-paste) actually matches the source statement — no dropped rows, no transposed digits, no lost debit/credit signs — by recomputing the running balance row by row and cross-checking it against the statement's own stated opening balance, closing balance, and transaction count. It flags every row it cannot confirm instead of assuming the extraction is clean.

## When to use it

Right after you've extracted a bank statement into rows and *before* you start matching those rows against the general ledger. This is a pre-reconciliation gate, not a reconciliation tool — it does not match transactions to GL entries, and it does not extract the PDF for you. Use it on output from any extraction method; it is not tied to a particular extractor.

## Prompt template

```
You are verifying the integrity of a bank statement extraction before I reconcile against it.
Do not reconcile, categorize, or match anything — only verify that the extracted table matches
the source statement's own stated figures.

STATEMENT ANCHORS (as printed on the statement):
- Opening balance: {OPENING_BALANCE}
- Closing balance: {CLOSING_BALANCE}
- Stated transaction count (if printed; write "not printed" if the statement doesn't show one): {TRANSACTION_COUNT}

EXTRACTED TABLE:
{PASTE_EXTRACTED_TABLE — include page/line reference per row if available}

Do the following:
1. List which of the three anchors above are actually available. If transaction count is
   missing, say explicitly that your verdict rests on two anchors, not three.
2. Recompute the running balance row by row, starting from the opening balance: each row's
   balance = previous balance + that row's signed amount.
3. Compare your recomputed running balance against:
   a. The statement's own printed running balance for each row, if one is shown.
   b. The stated closing balance (final computed balance should equal this).
   c. The stated transaction count vs. the number of rows you were given.
4. If the balance ties but the row count doesn't match, report this as a FAIL anyway — two
   offsetting errors can make a balance tie by coincidence even though a row is missing. Do
   not let a tying balance override a count mismatch.
5. For every discrepancy, identify the specific row(s) where it first appears and state the
   dollar size of the gap. You may suggest a hypothesis (e.g., "this gap equals exactly 2x
   this row's amount, consistent with a sign flip") but label it clearly as an unconfirmed
   hypothesis — never state it as fact, and never change the row yourself.
6. Flag, rather than resolve, any row whose debit/credit sign cannot be confirmed (no CR/DR
   marker, no visible minus sign, not derivable from a printed running balance). Do not infer
   the sign from the overall balance trend and move on silently — mark it
   [NEEDS REVIEW: sign ambiguous] with its row/page/line reference instead.
7. Do not invent the content of a row you believe was dropped. State only that a gap of a
   given size exists at a given position.
8. Output a verdict of PASS, PASS WITH GAPS, or FAIL, a row-by-row table with a Status column,
   a list of flagged items with page/line citations and recommended next action, and an
   explicit statement of what this check does NOT verify (e.g., payee accuracy, statement
   authenticity, GL matching).

If the opening balance or closing balance above is missing, say so and stop — do not produce
a verdict without both.
```

## Example output

```
# Extraction Integrity Report — Business Checking, Nov 2026

## Anchors Used
- Opening balance: $14,320.55 (stated)
- Closing balance: $13,014.51 (stated)
- Transaction count: 18 (stated)

## Verdict: FAIL
Row count mismatch (17 extracted vs. 18 stated) AND balance mismatch
(computed $15,864.51 vs. stated $13,014.51, gap $2,850.00). Two independent
anchors fail — do not reconcile against this table as-is.

## Flagged Items
- Row 7 (page 1, line 12), 11/12, "Wire Transfer Out – Vendor Services": extracted
  as +$1,200.00. Gap at this point is exactly 2x $1,200.00 — [NEEDS REVIEW: sign
  ambiguous, consistent with a sign flip, unconfirmed]. Confirm against source
  before reconciling.
- Gap between row 8 (11/13) and row 9 (11/16): extracted balance jumps by an amount
  consistent with one missing transaction near $450.00 — [NEEDS REVIEW: possible
  dropped row, page 1, between line 13 and line 14]. Pull the source statement for
  this date range and confirm no row was dropped.

## What This Check Does Not Verify
Payee/counterparty accuracy, statement authenticity, transaction categorization,
or GL matching — this check only verifies that the extraction's own arithmetic
reconciles to the statement's stated figures.
```

## Tips

- Always supply the transaction count if the statement prints one — it's the anchor that catches offsetting errors a balance tie-out alone would miss.
- If your extraction tool doesn't preserve page/line position per row, ask it to re-extract with that metadata, or expect this check to report "no page/line metadata available" on every flagged item.
- Run this before, not during, reconciliation — fixing a dropped or mis-signed row after you've already started matching against the GL means re-doing the matching work too.
