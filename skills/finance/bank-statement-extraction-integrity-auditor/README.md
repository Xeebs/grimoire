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
5. For every discrepancy where the statement DOES print a per-row running balance, identify
   the specific row where the computed and printed balance first diverge, and state the dollar
   size of the gap there. You may suggest a hypothesis (e.g., "this gap equals exactly 2x this
   row's amount, consistent with a sign flip") but label it clearly as an unconfirmed
   hypothesis — never state it as fact, and never change the row yourself.
6. For every discrepancy where the statement does NOT print a per-row running balance (so the
   only anchor is the opening-to-closing tie-out), localize by candidate-matching instead:
   a. Compute the gap = your computed final balance minus the stated closing balance.
   b. Test each row for a single, bounded, mechanical error that alone would close the gap
      exactly: a sign flip (gap = 2x the row's amount), a transposed pair of adjacent digits,
      or a single-digit substitution. Do not test combinations of rows or open-ended guesses.
      The qualifying direction depends on the row's sign, and BOTH directions must be tested
      on every row:
        - Debit rows (negative amounts): a transposition or substitution qualifies only if
          swapping the dollar-tens and dollar-units digits LOWERS the magnitude by exactly
          the gap.
        - Credit rows (positive amounts): a transposition or substitution qualifies only if
          swapping the dollar-tens and dollar-units digits RAISES the amount by exactly the
          gap.
      Testing only one direction and skipping the other silently under-enumerates the
      candidate set. Only digits actually printed on the statement may be transposed or
      substituted — never invent a leading zero or extra digit to manufacture a match (e.g.,
      $1.12 cannot become $10.12 under this test). Enumerate exhaustively: check every row's
      dollar-tens/dollar-units digit pair, in both directions, across the whole table, before
      reporting a candidate count — do not stop once a plausible-looking subset is found. Two
      rows with an identical printed amount are still two separate candidates.
   c. If exactly ONE row passes this test, localize the discrepancy to that row, flag it
      [NEEDS REVIEW] with its page/line citation, and label the specific edit as an
      unconfirmed hypothesis, same as step 5.
   d. If TWO OR MORE rows pass this test equally, do not pick one — report ALL of them
      together as an unresolved N-way ambiguity, each flagged
      [NEEDS REVIEW: candidate i of N for the $gap gap] with its own page/line citation and
      its own specific hypothesized edit, and state plainly that the anchors available cannot
      distinguish between them. Silently choosing one candidate over equally-valid others is
      exactly the kind of silent ambiguity-resolution this check exists to prevent.
   e. If NO row passes this test, say so explicitly: "No single-row mechanical error accounts
      for this gap with the anchors available; the discrepancy could not be localized to a
      specific row." Do not guess a row anyway.
7. Flag, rather than resolve, any row whose debit/credit sign cannot be confirmed (no CR/DR
   marker, no visible minus sign, not derivable from a printed running balance). Do not infer
   the sign from the overall balance trend and move on silently — mark it
   [NEEDS REVIEW: sign ambiguous] with its row/page/line reference instead.
8. Separately, flag any row whose description implies a direction that contradicts its
   printed sign — this is a different check from steps 6 and 7, and fires from the
   description text, not from whether a single-row fix would close a balance gap:
     - Outflow-type descriptions ("Wire Transfer Out," "Debit Card," "Check #...," "ACH
       Debit," "Bank Fee," and similar) carrying a positive (+) sign.
     - Inflow-type descriptions ("Deposit," "Interest," "ACH Credit," and similar) carrying a
       negative (−) sign.
   Mark it [NEEDS REVIEW: sign contradicts description] with its page/line reference. Do not
   infer or state what the corrected sign should be — flag the contradiction only.
9. Do not invent the content of a row you believe was dropped. State only that a gap of a
   given size exists at a given position.
10. Output a verdict of PASS, PASS WITH GAPS, or FAIL, a row-by-row table with a Status column,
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
  as +$1,200.00. An outflow-type description ("Wire Transfer Out") carrying a
  positive sign — [NEEDS REVIEW: sign contradicts description]. Separately, the
  gap at this point is consistent with a sign flip (2x $1,200.00 = $2,400.00 of
  the $2,850.00 total gap), but that is an unconfirmed hypothesis, not the
  corrected value — do not assume which sign is right. Confirm against source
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

### Example output — final-balance-only anchor, ambiguous localization

When the statement prints no per-row running balance and no transaction count — common on
retail checking statements — the only anchor is the opening-to-closing tie-out, and a gap can
sometimes be explained equally well by more than one row. In that case the output discloses
every equally-consistent row together instead of guessing one:

```
# Extraction Integrity Report — Personal Checking, Oct 2026

## Anchors Used
- Opening balance: $3,204.18 (stated)
- Closing balance: $6,273.05 (stated)
- Transaction count: not printed on statement — count check unavailable

## Verdict: PASS WITH GAPS
Opening/closing tie-out fails by $9.00 (computed $6,264.05 vs. stated $6,273.05).
Transaction count anchor unavailable (not printed on statement) — this verdict
rests on 2 of 3 possible anchors, not a full 3-anchor clearance.

## Flagged Items
- **Unresolved 5-way ambiguity for $9.00 gap** (no per-row running balance or
  transaction count printed — final-balance tie-out only):
  - Candidate 1 of 5 — Row 1 (p1/L5, 10/02, POS Debit – Trader Joe's), debit:
    extracted -$54.32. [NEEDS REVIEW: consistent with a digit transposition
    lowering the magnitude ($54.32 → $45.32), unconfirmed]
  - Candidate 2 of 5 — Row 2 (p1/L6, 10/03, Direct Deposit – Payroll), credit:
    extracted +$2,145.00. [NEEDS REVIEW: consistent with a digit transposition
    raising the amount ($2,145.00 → $2,154.00), unconfirmed]
  - Candidate 3 of 5 — Row 4 (p1/L8, 10/07, Check #221), debit: extracted
    -$187.65. [NEEDS REVIEW: consistent with a digit transposition lowering
    the magnitude ($187.65 → $178.65), unconfirmed]
  - Candidate 4 of 5 — Row 7 (p1/L11, 10/15, Direct Deposit – Payroll), credit:
    extracted +$2,145.00 — the same printed amount as Row 2, but a distinct row
    and therefore a distinct candidate. [NEEDS REVIEW: consistent with a digit
    transposition raising the amount ($2,145.00 → $2,154.00), unconfirmed]
  - Candidate 5 of 5 — Row 9 (p1/L13, 10/18, Debit Card – Whole Foods), debit:
    extracted -$76.44. [NEEDS REVIEW: consistent with a digit transposition
    lowering the magnitude ($76.44 → $67.44), unconfirmed]
  None of these five rows can be distinguished from the others with the anchors
  available. Pull the source statement and confirm each row's printed amount
  before reconciling.

## What This Check Does Not Verify
Payee/counterparty accuracy, statement authenticity, transaction categorization,
or GL matching — this check only verifies that the extraction's own arithmetic
reconciles to the statement's stated figures.
```

## Tips

- Always supply the transaction count if the statement prints one — it's the anchor that catches offsetting errors a balance tie-out alone would miss.
- If your extraction tool doesn't preserve page/line position per row, ask it to re-extract with that metadata, or expect this check to report "no page/line metadata available" on every flagged item.
- Run this before, not during, reconciliation — fixing a dropped or mis-signed row after you've already started matching against the GL means re-doing the matching work too.
- If your statement prints neither a per-row running balance nor a transaction count (common on retail checking statements), don't expect a single named row every time — the candidate set can be larger than it first looks, since both debit- and credit-direction transpositions must be enumerated, and rows with identical amounts still count separately. If the final-balance gap is explainable by a bounded error (sign flip, digit transposition) in more than one row equally, the check will report all of them together as an unresolved ambiguity rather than guess. That's the correct, honest output for that input, not a weaker result — pull the source statement to resolve it.
