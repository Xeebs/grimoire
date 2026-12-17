---
name: commission-plan-version-tie-out-auditor
description: Recomputes a rep's commission statement line-by-line against the exact comp plan version in effect on each deal's close date, validates split-credit and commissionable-status, and drafts a clause-cited dispute response — for Sales Compensation Analysts and RevOps Managers tracing a rep dispute.
industry: technology
role: Sales Compensation Analyst / RevOps Manager
trigger: A rep has disputed one or more lines on a commission statement (or RevOps is doing pre-payout QA before a statement is finalized), and the analyst needs to trace each disputed line back to the specific comp plan version in force on the deal's close date — not just the current plan — before responding.
---

## Context

The practitioner is a Sales Compensation Analyst or RevOps Manager holding three documents at once: the full history of comp plan versions (each with its own effective-date window and rate/tier/accelerator/split rules), a CRM closed-won export for the period, and the commission statement a rep is disputing. The comp plan changed mid-period at least once, so the question is never just "is the math right" — it's "which plan version governed this specific deal, based on its close date, and does the statement reflect that version." Tracing one disputed line today typically means manually cross-referencing three spreadsheets and a PDF, and the trace usually touches Finance, RevOps, payroll, and the rep's manager before it's resolved. This skill does the recompute and the version lookup in one pass and produces a line-by-line tie-out plus a draft response, so the analyst reviews and sends rather than builds from scratch.

## Required inputs

Ask for anything missing before proceeding — do not substitute assumptions for any of these:

1. **Comp plan document(s)** — every version that could apply to the period in scope, each with an explicit effective start date and end date (or "current"), and the verbatim clauses for: rate table/tiers, accelerator triggers, split-credit rules, the definition of "commissionable" (e.g. requires signed contract, first invoice, payment received), and clawback/chargeback terms.
2. **CRM closed-won export** for the period — at minimum: deal ID, close date, credited rep(s) and split percentage(s), ACV/TCV, product/deal type, and any status fields relevant to commissionability (contract signed date, invoice date, booking date if distinct from close date).
3. **The commission statement** under dispute — line items with deal ID, amount paid, and (if shown) the plan version or rate the statement claims to have applied.
4. **The materiality threshold** to use for calling a line a match vs. a variance (e.g. "$1 or 1%, whichever is greater"). If the practitioner doesn't supply one, state the default being used plainly in the output — do not apply a silent default.
5. *(Optional)* The rep's own dispute note, if this is a reactive trace rather than proactive QA.

## Instructions

1. **Build the plan-version timeline.** For every plan document given, extract: version label, effective start date, effective end date (or open-ended), and the specific clauses governing rate/tier, accelerator, split-credit, and commissionable-status, each tagged with its section/subsection number as written in the source. Do not paraphrase clause text in this step — extract it verbatim for later citation.

2. **Match each statement line to its CRM record** by deal ID. If a statement line has no matching CRM record, or a CRM record covering the period has no matching statement line, flag it — do not drop it silently.

3. **Determine the controlling plan version for each deal** by checking whether the deal's close date falls inside a version's effective window.
   - If close date falls cleanly inside exactly one version's window, that version controls — cite it by label and date range.
   - If the close date falls on or within the ambiguity zone of a version boundary (e.g. the cutover date itself, or the plan document doesn't specify which date field — close date, booking date, or contract signature date — governs version selection), do **not** pick one. Mark it `[NEEDS REVIEW]` and state exactly why the version is undetermined.

4. **Validate split-credit allocation** for every multi-rep deal: sum all credited reps' split percentages for that deal. If they sum to exactly 100%, proceed. If they sum to anything else, mark the deal `[NEEDS REVIEW]` — never normalize, round, or assume how the remainder should be allocated.

5. **Validate commissionable status** against the controlling plan version's own definition (not a generic assumption). If the plan requires conditions (e.g. signed contract, invoice issued) that the CRM export doesn't show data for, mark `[NEEDS REVIEW]` rather than assuming the deal is or isn't commissionable.

6. **Recompute the expected commission** for every deal that cleared steps 3–5, using the controlling plan version's rate table/tier/accelerator rules applied to the CRM deal's ACV/TCV and the rep's validated split percentage. Show the arithmetic (rate × base × split = amount), not just the result.

7. **Compare recomputed amount to the statement amount** against the stated materiality threshold:
   - Within threshold → `MATCH`.
   - Outside threshold → `VARIANCE`, with the dollar/percentage gap, direction (over/under-paid), and the specific clause that drives the correct figure.
   - Any line that couldn't complete steps 3–5 → `NEEDS REVIEW`, never forced into MATCH or VARIANCE.

8. **Draft the rep-facing response** for every `VARIANCE` and `NEEDS REVIEW` line: plain-language explanation, the plan clause cited (section number + quoted operative text), and the CRM fields the calculation drew from. For `NEEDS REVIEW` lines, the draft must ask a clarifying question or state what's missing — it must not assert a payout determination.

## Output format

```
## Commission Tie-Out — {Rep name/ID}, {Period}
Plan versions in scope: {label, effective window} for each version supplied
Materiality threshold: {value} ({stated default, if none was supplied})

### Line-by-Line Tie-Out
| Deal ID | Close Date | Controlling Plan Version | Split (CRM) | Statement Amount | Recomputed Amount | Status | Clause Cited |
|---|---|---|---|---|---|---|---|

### Variance & Needs-Review Detail
For each VARIANCE or NEEDS REVIEW line:
- Deal ID — what's wrong or unresolved, the clause cited (section + quoted text), the CRM fields used, and the arithmetic shown in full.

### Draft Rep Response (FOR ANALYST REVIEW — NOT FOR DIRECT SEND)
Per disputed line: plain-language paragraph citing the plan clause and CRM facts. NEEDS REVIEW lines ask a question rather than asserting an outcome.

### Open Items
Bulleted list of every [NEEDS REVIEW] item requiring a human decision before this can close.
```

## Auditability block

- Every `MATCH` or `VARIANCE` row's "Clause Cited" column names the plan version, section/subsection number, and a short verbatim quote of the operative clause — never a paraphrase presented as the source text, and never a section number invented when the supplied plan document doesn't contain one.
- Every recomputed amount shows its arithmetic inline (rate × base × split) so the analyst can hand-verify it without re-deriving the formula.
- Plan-version ambiguity (boundary-date or undefined governing-date-field cases), non-100%-summing splits, and unverifiable commissionable status are each marked `[NEEDS REVIEW: <specific reason>]` — the reason must name the exact data gap or ambiguity, not just "unclear."
- The materiality threshold actually used is always stated in the output header, whether supplied by the practitioner or defaulted — a default is never applied silently.
- The draft rep response is explicitly labeled as a draft requiring analyst review before sending, and uses determination language ("you are owed/overpaid X") only on lines marked `VARIANCE` with a cited clause — never on `NEEDS REVIEW` lines.

## Constraints

- Do not pick a controlling plan version when the close date falls on a boundary or the plan doesn't specify the governing date field — flag it instead of guessing.
- Do not normalize, round, or silently reallocate split percentages that fail to sum to 100%.
- Do not treat a CRM "Closed Won" status as automatically commissionable — check it against the plan's own written definition and the data actually supplied.
- Do not invent clause numbers, section numbers, or quoted plan language not present in the supplied plan document.
- Do not send or format the dispute-response draft as a final rep-facing communication — it is always a draft pending analyst review.
- Do not make clawback, termination-forfeiture, or other legal/HR determinations — flag those for escalation rather than resolving them.
- Do not apply a materiality threshold without stating it in the output, whether supplied or defaulted.
