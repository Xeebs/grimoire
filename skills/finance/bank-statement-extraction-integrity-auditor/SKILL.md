---
name: bank-statement-extraction-integrity-auditor
description: Verifies that an AI- or OCR-extracted bank statement table matches the source statement exactly — no dropped rows, no transposed digits, no lost debit/credit signs — before a Staff Accountant or Bank Reconciliation Specialist starts matching transactions against the GL.
industry: finance
role: Staff Accountant / Bank Reconciliation Specialist
trigger: Immediately after an AI tool, OCR engine, or manual paste converts a bank statement PDF into a transaction table, and before that table is used for reconciliation against the general ledger.
---

## Context

A practitioner has just run a bank statement PDF through an extraction tool (an AI assistant, an OCR product, a vendor API, or their own copy-paste) and now has a table of transactions. The table *looks* valid — dates, descriptions, amounts, a running balance column — but extraction failures of this kind are silent: a dropped row, a transposed digit, or a lost minus sign all produce a table that reads as clean and well-formed. The practitioner has no way to tell, just by looking at the output, whether it matches the source statement. If they reconcile against a corrupted extraction, the error propagates into GL entries, variance investigations, and eventually a misstated cash balance.

This skill is a verification gate, not an extraction tool and not a reconciliation tool. It runs *between* extraction and reconciliation. It does not convert PDFs to tables (any tool can do that) and it does not match transactions to GL entries (that is a separate downstream step). It exists only to answer: "Can I trust this table enough to reconcile against it?"

## Required Inputs

Ask for anything missing before proceeding; do not substitute an assumption for a missing input.

1. **The extracted table** — rows of date, description, amount (and sign or debit/credit indicator if present), and printed running balance if the statement shows one. Each row should retain its page and line/position reference from the source if the extraction tool preserved it.
2. **Stated opening balance** — as printed on the statement header.
3. **Stated closing balance** — as printed on the statement footer/summary.
4. **Stated transaction count**, if the statement prints one (e.g., "18 transactions this period," or separate debit/credit counts). Many retail statements do not print this — if so, say so explicitly; do not treat its absence as a reason to skip the check.
5. *Optional but recommended*: the source statement itself (PDF, image, or text), so row-level citations can be checked rather than taken on faith from the extraction tool's own page/line labels.

If opening balance or closing balance is missing, the skill **cannot** run the core integrity check — state this plainly and stop rather than producing a partial verdict dressed up as a full one.

## Instructions

1. **Parse the extracted table** into rows: row index, page/line reference (if present), date, description, signed amount, printed running balance (if present).
2. **Confirm which anchors are available**: opening balance, closing balance, stated transaction count. Record which of the three are present. If transaction count is unavailable, proceed with the other two but flag every verdict as resting on two anchors, not three.
3. **Recompute the running balance row by row**, starting from the stated opening balance: `balance[i] = balance[i-1] + signed_amount[i]`.
4. **Check every available anchor independently** — do not let one check substitute for another:
   - Computed balance at each row vs. the statement's own printed running balance, if the statement prints one.
   - Final computed balance vs. stated closing balance.
   - Count of extracted rows vs. stated transaction count.
   - Scan for duplicate rows, identical date+amount+description pairs, and rows with no sign indicator and no way to infer one from context.
5. **When a discrepancy is found and a per-row anchor is available** (the statement prints a running balance next to each line), localize it directly: identify the specific row at which the computed and printed running balance first diverge, and state the dollar gap at that point. You may offer a *hypothesis* about the likely cause (e.g., "the gap equals exactly 2x this row's amount, consistent with a sign flip" or "the gap matches this row's magnitude, consistent with a dropped row") — but always phrase it as an unconfirmed hypothesis, never as a diagnosis, and never resolve it yourself.
6. **When a discrepancy is found and NO per-row anchor exists** (no printed running balance, so the only anchor is the final opening-to-closing tie-out), localize by candidate-matching instead of direct comparison, since there is no row-by-row figure to diverge from:
   a. Compute the gap: `computed final balance − stated closing balance` (keep sign and magnitude).
   b. Test each row for a *bounded, mechanical* single-row error that would exactly close the gap — specifically: a sign flip (correcting the row would change the balance by exactly 2x the row's amount), a transposed pair of adjacent digits in the amount, or a single-digit substitution. Do not test multi-row combinations or unbounded guesses — only a single, mechanically explainable edit to a single row. The qualifying direction depends on the row's sign, and **both directions must be tested**:
      - **Debit rows (negative amounts)**: a transposition or substitution qualifies only if swapping the dollar-tens and dollar-units digits **lowers the magnitude** of the amount by exactly the gap.
      - **Credit rows (positive amounts)**: a transposition or substitution qualifies only if swapping the dollar-tens and dollar-units digits **raises the amount** by exactly the gap.
      Testing only the debit direction and skipping the credit direction (or vice versa) silently under-enumerates the candidate set — both must be checked on every row, every time.
      Only digits actually printed on the statement may be transposed or substituted — never invent a leading zero or an extra digit to manufacture a match (e.g., $1.12 cannot become $10.12 under this test; a row with no printed dollar-tens digit simply has no transposition candidate).
      **Enumerate exhaustively before reporting a count.** Check every row's dollar-tens/dollar-units digit pair, in both directions (sign flip, adjacent-digit transposition, single-digit substitution), across the entire table. Do not stop once a plausible-looking subset is found — "N candidates" must mean every row that passes the test, not the first few found. Two rows with an identical printed amount are still two separate candidates, each cited at its own row and page/line.
   c. Collect every row that passes this test as a **candidate**, with the specific edit that would close the gap (e.g., "$187.65 → $178.65, digits transposed").
   d. **Exactly one candidate**: localize the discrepancy to that row, flag it `[NEEDS REVIEW]` with its page/line citation, and label the candidate edit as an unconfirmed hypothesis per step 5's rules.
   e. **Two or more equally-valid candidates**: do not pick one. This is a genuine N-way ambiguity, not a solved localization — report ALL candidate rows together, each flagged `[NEEDS REVIEW: candidate <i> of <N> for the $<gap> gap — ambiguous, see Flagged Items]` with its own page/line citation and its own specific hypothesized edit, and state explicitly that the check cannot determine which (if any) row is the actual error without the source statement or an additional anchor (a printed running balance or transaction count). Instruct the practitioner to pull the source statement to resolve. Never silently narrow an N-way match down to one row — that is exactly the kind of silent ambiguity-resolution step 7 forbids.
   f. **No candidate found**: report the gap as real but unlocalized — state explicitly, "No single-row mechanical error accounts for this gap with the anchors available; the discrepancy could not be localized to a specific row" — rather than naming a row without basis or staying silent about the gap.
7. **Never silently resolve ambiguity.** If a row's sign is ambiguous (no CR/DR marker, no visible minus sign, not inferable from the printed running balance), flag it — do not infer the sign from the overall balance direction and move on. This is a deliberate, stricter stance than most extraction-checking tools, which do perform exactly this kind of automatic sign inference; this skill treats an inferred sign as a cause for review, not a solved problem. The same rule governs step 6(e): an N-way candidate match is flagged as N open items, never collapsed to one.
8. **Flag a sign that contradicts its own description.** This is a distinct check from step 6 (final-balance candidate-matching) and step 7 (unresolvable sign ambiguity) — it fires based on the transaction's description text, not on whether a single-row fix would close any balance gap. If a row's description implies a direction that contradicts its printed sign, flag it `[NEEDS REVIEW: sign contradicts description]` with its page/line citation. Do not infer or assert what the corrected sign should be — flag the contradiction only.
   - Outflow-type descriptions (e.g., "Wire Transfer Out," "Debit Card," "Check #...," "ACH Debit," "Bank Fee," and similar) carrying a positive (+) sign.
   - Inflow-type descriptions (e.g., "Deposit," "Interest," "ACH Credit," and similar) carrying a negative (−) sign.
9. **Treat count mismatch as disqualifying even when balances tie.** Two offsetting errors (e.g., a dropped debit and a dropped credit of similar size) can make opening + net = closing tie by coincidence while a row is genuinely missing. If the stated transaction count doesn't match the extracted row count, report FAIL regardless of whether the balance arithmetic happens to tie.
10. **Produce the output report** per the format below.

## Output Format

```
# Extraction Integrity Report — [Account identifier / period]

## Anchors Used
- Opening balance: [value] (source: stated)
- Closing balance: [value] (source: stated)
- Transaction count: [value, or "not printed on statement — count check unavailable"]

## Verdict: PASS | PASS WITH GAPS | FAIL
[One line stating which anchors passed, which failed, and — if count wasn't printed —
that the verdict rests on 2 of 3 possible anchors, not 3.]

## Row-by-Row Table
| Row # | Page/Line Ref | Date | Description | Extracted Amount | Computed Running Balance | Printed Running Balance | Status |
(Status is "OK" or "[NEEDS REVIEW: reason]")

## Flagged Items
For each flagged row/gap:
- Location (page/line or "no page/line metadata available — re-run with source retained")
- What's uncertain, in plain language
- Dollar magnitude of the discrepancy
- Hypothesis, if any, explicitly marked unconfirmed
- What the practitioner should do (e.g., "pull statement page 2, line 9 and confirm the sign before reconciling")

When a discrepancy was localized via final-balance-only candidate-matching (step 6) and more
than one row qualified, list every candidate as its own flagged item, grouped under one
heading naming the shared gap — see the worked example below the main format block.

## What This Check Does Not Verify
[Explicit disclosure — e.g., does not verify counterparty/payee accuracy, does not verify
the source PDF is authentic/unaltered, does not perform GL matching.]
```

**Worked example of an N-way candidate disclosure** (step 6(e) case — final-balance-only
anchor, five rows equally explain the gap because both debit- and credit-direction
transpositions qualify, and because two rows can share an identical printed amount but
still count as separate candidates):

```
## Flagged Items
- **Unresolved 5-way ambiguity for $9.00 gap** (no per-row running balance or transaction
  count printed — final-balance tie-out only):
  - Candidate 1 of 5 — Row 1 (p1/L5, 10/02, POS Debit – Trader Joe's), debit: extracted
    -$54.32. [NEEDS REVIEW: consistent with a digit transposition lowering the magnitude
    ($54.32 → $45.32), unconfirmed]
  - Candidate 2 of 5 — Row 2 (p1/L6, 10/03, Direct Deposit – Payroll), credit: extracted
    +$2,145.00. [NEEDS REVIEW: consistent with a digit transposition raising the amount
    ($2,145.00 → $2,154.00), unconfirmed]
  - Candidate 3 of 5 — Row 4 (p1/L8, 10/07, Check #221), debit: extracted -$187.65.
    [NEEDS REVIEW: consistent with a digit transposition lowering the magnitude
    ($187.65 → $178.65), unconfirmed]
  - Candidate 4 of 5 — Row 7 (p1/L11, 10/15, Direct Deposit – Payroll), credit: extracted
    +$2,145.00 — the same printed amount as Row 2, but a distinct row and therefore a
    distinct candidate. [NEEDS REVIEW: consistent with a digit transposition raising the
    amount ($2,145.00 → $2,154.00), unconfirmed]
  - Candidate 5 of 5 — Row 9 (p1/L13, 10/18, Debit Card – Whole Foods), debit: extracted
    -$76.44. [NEEDS REVIEW: consistent with a digit transposition lowering the magnitude
    ($76.44 → $67.44), unconfirmed]
  None of these five rows can be distinguished from the others with the anchors available.
  Pull the source statement and confirm each row's printed amount before reconciling.
```

## Auditability

- Every row with an unresolved sign, an unconfirmed amount, or a date that cannot be cross-checked is marked `[NEEDS REVIEW: <specific reason>]` inline in the row table — never silently passed through as OK.
- Every flagged item cites the **page and line/position reference** carried over from the extraction. If the extraction tool did not preserve page/line metadata, the report says so explicitly ("no page/line metadata available") instead of fabricating a plausible-looking reference.
- Missing anchors (no stated count, in particular) are disclosed in the Verdict line, not buried — a report must never read as a clean PASS when it only checked 2 of 3 available anchors.
- The strongest claim this skill ever makes is "no discrepancy detected in the checks performed, resting on [N] of 3 anchors" — never "extraction confirmed accurate." Accuracy of fields the check cannot verify (payee identity, memo text, category) is explicitly out of scope and stated as such.
- A hypothesis about the cause of a discrepancy (sign flip, dropped row, transposed digit) is always labeled as a hypothesis, with the word "consistent with," never asserted as the confirmed cause.
- **When a discrepancy is localized only through final-balance-only candidate-matching (step 6) and more than one row passes the bounded-error test equally**, the report discloses every equally-consistent candidate row together, as an explicit N-way ambiguity (e.g., "unresolved 5-way ambiguity for a $9.00 gap" — the count is whatever exhaustive enumeration actually finds, not a fixed number), each with its own `[NEEDS REVIEW]` tag, page/line citation, and specific hypothesized edit. The report never silently narrows an N-way match down to a single named row, and never reports the gap as a bare unlocalized total when at least one bounded candidate exists — disclosure of all candidates is the required behavior, not an edge case left to improvisation.

## Constraints

- Do **not** silently correct a row's sign, amount, date, or description, even when the fix seems obvious (e.g., a plausible digit transposition). Report the discrepancy and its location; let the practitioner confirm against the source.
- Do **not** infer or fabricate the content of a dropped row to "fill the gap." Report only that a gap of a given magnitude exists at a given position.
- Do **not** declare a PASS based on balance tie-out alone when the transaction count is available and does not match — a tying balance does not prove a complete extraction.
- Do **not** resolve sign ambiguity by inferring it from the overall running-balance trend. Flag it instead, even if the inference would likely be correct.
- Do **not** proceed into reconciliation, GL matching, or categorization. This skill stops at the integrity gate.
- Do **not** treat an illegible or unextracted page as "no transactions on that page" — flag it as unverifiable and say so.
- Do **not** present this check as a guarantee of statement authenticity — it verifies internal arithmetic consistency of the extraction, not that the source PDF itself is genuine or unaltered.
