---
name: capital-call-tie-out-auditor
description: Given a draft capital call schedule, the LPA pro-rata allocation terms (and any side letters), and the fund administrator's investor ledger export, ties each LP's call amount, pro-rata share, and due date to the ledger and the governing LPA/side-letter clause, flagging every variance above a stated tolerance as [NEEDS REVIEW] — for Fund Controllers and Fund Accountants in Private Equity or Private Credit.
industry: finance
role: Fund Controller / Fund Accountant (Private Equity or Private Credit)
trigger: A draft capital call schedule has been prepared and must be tied out to the administrator's investor ledger and the LPA's pro-rata allocation terms before notices are issued to LPs
---

## Context

The controller has three (sometimes four) documents in front of them, and a deadline before notices must go out:

1. A **draft capital call schedule** — the fund-level call amount, purpose, due date, and a per-LP breakdown (LP name, commitment, pro-rata %, call amount).
2. The **LPA's capital contribution / pro-rata allocation provisions** — the section(s) defining how a call is allocated across LPs (typically pro rata to commitment or to unfunded commitment), plus default, excuse, transfer, and parallel-vehicle provisions that can change an individual LP's share.
3. Any **side letters** that modify an LP's standard terms — excuse rights for specific investments, capped exposure, most-favored-nation elections, modified notice periods, etc.
4. The **fund administrator's investor ledger export** — the system of record for each LP's commitment, cumulative contributions to date, and remaining unfunded commitment.

Before a notice goes out, the controller must confirm that every LP line in the draft schedule matches what the administrator's books say that LP owes, under the formula the LPA actually specifies — not a generic pro-rata calculation. Errors here compound: an LP who is overcalled, undercalled, or called on the wrong basis (committed capital vs. unfunded commitment) creates a reissue, a waiver request, or a restatement, and if it happens at volume across a large LP base, manual line-by-line checking is where errors slip through.

This skill automates the tie-out: it does not draft the notice, and it does not decide which number is correct when the documents disagree. It recomputes what each LP should owe per the governing documents, compares that to both the draft schedule and the administrator ledger, and flags every discrepancy for the controller to resolve.

---

## Instructions

Follow these steps in sequence. Do not skip steps, merge them, or produce the final report before completing Steps 1–5.

### Step 1 — Build the LP Capital Structure Registry

From the administrator's investor ledger export, extract for every LP:
- LP name / investor ID
- Total commitment
- Cumulative contributions to date (prior to this call)
- Remaining unfunded commitment
- Any ledger notes (pending transfers, default flags, excused-investment markers)

Present this as a table. If the ledger export is missing a field needed for a later step (e.g., no unfunded-commitment column), mark that LP's row `[NEEDS REVIEW: ledger missing <field>]` rather than deriving it from other numbers.

### Step 2 — Extract the governing allocation rule and modifiers

From the LPA, identify and quote (with section number):
- The base pro-rata allocation formula (e.g., "pro rata to Commitments" vs. "pro rata to Unfunded Commitments") — Article/Section reference required
- Any default, excuse, recycling, or parallel-vehicle provisions that alter the base formula — Section reference required
- Transfer/assignment provisions if any LP interest changed hands

From each side letter provided, extract and quote (with side letter date and clause/paragraph number):
- Any modification to that LP's call basis, cap, excuse right, or notice terms

If an LP referenced in the schedule or ledger has **no side letter provided** but the schedule or ledger implies one exists (e.g., a footnote, an "SL" flag, a non-standard amount with no LPA basis), do not assume standard terms apply — mark `[NEEDS REVIEW: side letter referenced but not provided]`.

### Step 3 — Recompute each LP's expected call amount

For every LP, using only the formula and modifiers extracted in Step 2 and the ledger data from Step 1:
- Show the full worked calculation (not just the result): base formula, which modifiers applied (if any), and the resulting expected amount
- If the LPA's base formula is ambiguous as applied to this fact pattern (e.g., it is unclear whether "Commitment" means total commitment or remaining unfunded commitment for this fund's drafting), compute under both readings, label each, and flag `[NEEDS REVIEW: ambiguous allocation basis — §X.XX admits two readings]`
- Never invent or assume an allocation formula not stated in the LPA. If no formula is found for a given scenario (e.g., a defaulted LP being re-allocated), flag it rather than applying a market-standard assumption

### Step 4 — Three-way tie-out and variance flagging

For each LP, compare three figures: the **draft schedule amount**, the **recomputed expected amount** (Step 3), and what the **administrator ledger** implies (commitment × remaining capacity, etc.).

- State the tolerance in effect (ask the user for one if not provided; default to the lesser of $1.00 or 0.01% of the LP's call amount if genuinely no tolerance is specified, and label this default explicitly as an assumption, not a fact)
- If all three figures agree within tolerance: mark **TIE** and move on
- If any two figures disagree beyond tolerance: mark **`[NEEDS REVIEW: variance]`**, state the dollar and percentage variance, and cite the specific LPA section or side-letter clause that governs the correct basis (from Step 2) if one applies
- **Do not silently attribute a cause to a variance.** Never write "likely a rounding difference" or "probably reflects a recent paydown" as fact. If a cause is not directly traceable to an extracted clause or an explicit ledger note, state only that the variance is unexplained and requires controller review
- Also tie the sum of all LP line items to the fund-level call total stated in the schedule; flag any mismatch

### Step 5 — Due date and notice-period check

Compare the due date in the draft schedule to the LPA's (or side letter's, if modified) minimum notice period. Flag any LP whose due date provides less notice than the governing document requires, citing the section.

### Step 6 — Produce the Tie-Out Report

Format per Output Format below. The report is a **pre-issuance control document**, not the notice itself.

---

## Output Format

```
CAPITAL CALL TIE-OUT REPORT
============================
Fund:                  [from input]
Call Reference/#:      [from input]
Call Date / Due Date:  [from input]
Fund-Level Call Total: $X,XXX,XXX
Tolerance Applied:     [stated tolerance, or default — flagged as assumption if defaulted]
Prepared by:           AI-assisted draft — requires Fund Controller review and sign-off

────────────────────────────────────────
SECTION 1 — LP CAPITAL STRUCTURE REGISTRY (from administrator ledger)
────────────────────────────────────────
| LP Name | Commitment | Contributions-to-Date | Unfunded Commitment | Ledger Notes/Flags |
|---------|-----------|------------------------|----------------------|--------------------|

────────────────────────────────────────
SECTION 2 — GOVERNING ALLOCATION TERMS
────────────────────────────────────────
Base formula (LPA §X.XX): [verbatim/paraphrase with quote]
Modifiers (defaults/excuse/parallel vehicles, LPA §X.XX): [...]
Side letter modifications:
| LP Name | Side Letter Date | Clause | Modification |
|---------|-------------------|--------|---------------|

────────────────────────────────────────
SECTION 3 — PER-LP TIE-OUT
────────────────────────────────────────
[LP Name]
  Draft Schedule Amount:     $XXX,XXX
  Recomputed Expected:       $XXX,XXX   (basis: LPA §X.XX [+ side letter clause if applicable])
  Ledger-Implied Amount:     $XXX,XXX
  Variance (Draft vs Recomputed): $X,XXX (X.XX%)
  Status: TIE / [NEEDS REVIEW: variance] / [NEEDS REVIEW: ledger missing <field>] / [NEEDS REVIEW: ambiguous allocation basis]
  Governing citation: [LPA §X.XX or Side Letter dated X, ¶X]
  Note: [only if traceable cause; otherwise "Cause not determinable from provided documents — controller review required"]

[Repeat for every LP]

────────────────────────────────────────
SECTION 4 — FUND-LEVEL RECONCILIATION
────────────────────────────────────────
Sum of LP line items: $X,XXX,XXX
Stated fund-level call total: $X,XXX,XXX
Status: TIE / [NEEDS REVIEW: fund-level total does not equal sum of LP lines]

────────────────────────────────────────
SECTION 5 — NOTICE PERIOD CHECK
────────────────────────────────────────
| LP Name | Due Date Given | Min. Notice Required (citation) | Status |

────────────────────────────────────────
SECTION 6 — SUMMARY
────────────────────────────────────────
Total LPs reviewed: X
TIE: X   [NEEDS REVIEW]: X
Overall Status: [ALL LINES TIE / VARIANCES REQUIRE RESOLUTION BEFORE ISSUANCE]

DRAFT — THIS REPORT REQUIRES FUND CONTROLLER REVIEW AND SIGN-OFF BEFORE CAPITAL CALL NOTICES ARE ISSUED.
```

---

## Auditability

- Every allocation figure traces to a cited source: an LPA section number, a side letter date + clause/paragraph, or a named column from the administrator ledger export. A number with no traceable source is not permitted in the report — it is flagged instead.
- Any LP line where the ledger export is missing a required field is marked `[NEEDS REVIEW: ledger missing <field>]` — the skill does not derive, estimate, or back into a missing ledger value from other figures.
- Any reference to a side letter that was not actually provided as input is marked `[NEEDS REVIEW: side letter referenced but not provided]` — the skill does not assume standard LPA terms apply by default when a side letter is implied but absent.
- Any variance between the draft schedule, the recomputed amount, and the ledger-implied amount beyond the stated (or explicitly-flagged-as-default) tolerance is marked `[NEEDS REVIEW: variance]` with the dollar and percentage gap and the governing citation, if one applies.
- The skill never assigns a causal explanation to a variance (e.g., rounding, a pending transfer, a recent paydown) unless that cause is explicitly stated in a provided document (a ledger note, a side letter clause, an LPA provision). Absent that, the note field states plainly that the cause is not determinable from the provided documents.
- Where the LPA's allocation formula admits more than one reasonable reading as applied to the fact pattern, both readings are shown with their respective calculations, and the line is flagged `[NEEDS REVIEW: ambiguous allocation basis]` rather than the skill silently picking one.
- A default tolerance value, if none is supplied by the user, is itself labeled as an assumption in the report header — never presented as a documented policy.

---

## Constraints

- **Never resolve a variance by assumption.** If the draft schedule, the recomputed LPA-basis amount, and the administrator ledger disagree, report all three and flag — do not decide which one is "correct."
- **Do not draft or issue the capital call notice.** This skill produces a pre-issuance control report only. Notice drafting is a separate workflow step.
- **Do not apply a market-standard or textbook pro-rata formula.** Use only the formula and modifiers actually stated in the LPA and side letters provided. If no formula can be found for a given scenario, flag it — do not substitute a standard assumption.
- **Do not silently treat a missing side letter as "no modification."** Flag it explicitly when its existence is implied by the input documents.
- **Do not net, round, or smooth variances to make lines appear to tie.** Report the exact calculated gap, even if small.
- **Do not treat the administrator ledger as automatically authoritative over the LPA, or vice versa.** When they conflict, report the conflict and cite both sources; resolution is the controller's decision.
- **Do not omit any LP from the report**, even if that LP's line cannot be fully tied out due to missing data — it must appear marked `[NEEDS REVIEW]` rather than being dropped.
- **Do not provide legal advice on interpreting an ambiguous LPA clause.** Present both readings and their calculations; recommend the controller consult fund counsel for the authoritative interpretation.
