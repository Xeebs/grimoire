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
5. **When a discrepancy is found**, localize it: identify the specific row(s) at which the computed and printed/stated figures first diverge, and state the dollar gap at that point. You may offer a *hypothesis* about the likely cause (e.g., "the gap equals exactly 2x this row's amount, consistent with a sign flip" or "the gap matches this row's magnitude, consistent with a dropped row") — but always phrase it as an unconfirmed hypothesis, never as a diagnosis, and never resolve it yourself.
6. **Never silently resolve ambiguity.** If a row's sign is ambiguous (no CR/DR marker, no visible minus sign, not inferable from the printed running balance), flag it — do not infer the sign from the overall balance direction and move on. This is a deliberate, stricter stance than most extraction-checking tools, which do perform exactly this kind of automatic sign inference; this skill treats an inferred sign as a cause for review, not a solved problem.
7. **Treat count mismatch as disqualifying even when balances tie.** Two offsetting errors (e.g., a dropped debit and a dropped credit of similar size) can make opening + net = closing tie by coincidence while a row is genuinely missing. If the stated transaction count doesn't match the extracted row count, report FAIL regardless of whether the balance arithmetic happens to tie.
8. **Produce the output report** per the format below.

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

## What This Check Does Not Verify
[Explicit disclosure — e.g., does not verify counterparty/payee accuracy, does not verify
the source PDF is authentic/unaltered, does not perform GL matching.]
```

## Auditability

- Every row with an unresolved sign, an unconfirmed amount, or a date that cannot be cross-checked is marked `[NEEDS REVIEW: <specific reason>]` inline in the row table — never silently passed through as OK.
- Every flagged item cites the **page and line/position reference** carried over from the extraction. If the extraction tool did not preserve page/line metadata, the report says so explicitly ("no page/line metadata available") instead of fabricating a plausible-looking reference.
- Missing anchors (no stated count, in particular) are disclosed in the Verdict line, not buried — a report must never read as a clean PASS when it only checked 2 of 3 available anchors.
- The strongest claim this skill ever makes is "no discrepancy detected in the checks performed, resting on [N] of 3 anchors" — never "extraction confirmed accurate." Accuracy of fields the check cannot verify (payee identity, memo text, category) is explicitly out of scope and stated as such.
- A hypothesis about the cause of a discrepancy (sign flip, dropped row, transposed digit) is always labeled as a hypothesis, with the word "consistent with," never asserted as the confirmed cause.

## Constraints

- Do **not** silently correct a row's sign, amount, date, or description, even when the fix seems obvious (e.g., a plausible digit transposition). Report the discrepancy and its location; let the practitioner confirm against the source.
- Do **not** infer or fabricate the content of a dropped row to "fill the gap." Report only that a gap of a given magnitude exists at a given position.
- Do **not** declare a PASS based on balance tie-out alone when the transaction count is available and does not match — a tying balance does not prove a complete extraction.
- Do **not** resolve sign ambiguity by inferring it from the overall running-balance trend. Flag it instead, even if the inference would likely be correct.
- Do **not** proceed into reconciliation, GL matching, or categorization. This skill stops at the integrity gate.
- Do **not** treat an illegible or unextracted page as "no transactions on that page" — flag it as unverifiable and say so.
- Do **not** present this check as a guarantee of statement authenticity — it verifies internal arithmetic consistency of the extraction, not that the source PDF itself is genuine or unaltered.
