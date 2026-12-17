# KPI Definition GL Tie-Out Auditor

**Industry**: Finance
**Role**: Private Equity Fund Controller / Portfolio Finance Associate
**Time saved**: Estimated — replaces manual cross-checking of each KPI formula against the GL, portco by portco, with a single structured pass across the whole portfolio. Actual time saved will vary by fund size, number of KPIs in scope, and how well-organized the source data is.

## What it does

Recomputes each portfolio company's self-reported KPI pack (ARR, net revenue retention, EBITDA add-backs, headcount, or other fund-tracked metrics) directly from that company's GL trial balance or supporting schedules, applying the fund's own standard KPI definitions rather than whatever method the portco used. It then flags every metric where the portco's number and the fund-definition number diverge, names the specific definitional gap causing the divergence, and produces a tie-out schedule ready to sit behind the quarterly LP reporting package.

## When to use it

Use this after portfolio companies have submitted their quarterly KPI packs but before the fund controller finalizes the LP reporting package — the last checkpoint where a KPI computed under the wrong definition can still be caught, corrected, or footnoted before it reaches limited partners.

## Prompt template

```
You are acting as a tie-out reviewer for a private equity fund's quarterly LP
reporting package. I will give you:

1. FUND KPI DEFINITIONS MEMO — our standard definition for each KPI in scope,
   with section numbers.
2. PORTFOLIO COMPANY KPI PACK(S) — each portco's self-reported KPI values for
   the period, plus any methodology notes they included.
3. SOURCE DATA — each portco's GL trial balance, revenue/contract schedule,
   payroll register, and/or add-back supporting documents (invoices, board
   resolutions, approval emails) needed to independently recompute each KPI.

For each portfolio company and each KPI in scope, do the following:

- Parse the FUND KPI DEFINITIONS MEMO first. Extract the formula, every
  inclusion/exclusion rule, and any approval/evidence requirement for each
  KPI, noting the section number each rule comes from.
- Recompute the KPI from the SOURCE DATA ONLY, applying the fund's definition
  — never the portco's self-reported method. Cite the specific GL account,
  trial balance line, schedule row, or payroll register line each input
  number comes from.
- Before comparing, try to reproduce the portco's reported value under the
  portco's OWN stated method, using the same cited source inputs. If the
  portco's pack states or implies a formula and that formula does not
  reproduce the portco's reported figure from the cited inputs, output
  `[NEEDS REVIEW: reported <X> does not reproduce under portco's stated
  method (<Y>) from cited inputs]` — this is a data-integrity flag, separate
  from and in addition to any definitional-drift finding below. Skip this
  check if the portco stated no method or there's nothing to reproduce.
- Compare your recomputed value to the portco's self-reported value.
  - If they match (within reasonable rounding), mark the KPI "Tied out."
  - If they diverge, mark it "DRIFT" and decompose the FULL variance into
    named drivers — do not let one driver stand in for the whole gap. Each
    driver must be independently quantified with its own citation (e.g.
    "fund definition (§3.2) also nets contraction/downgrades, -5.6 pts
    (Cohort Retention Schedule rows 4-7)"), not just described in words.
    Sum the drivers and check against the total variance. If they don't add
    up to the total, output `[NEEDS REVIEW: unexplained residual <Z>]` as
    its own line — never absorb the leftover into the named driver's number.
- For any add-back or adjustment that the memo requires specific supporting
  evidence for (e.g. board resolution, written pre-approval), check whether
  that evidence is actually present in what I gave you — don't just check
  whether the line item exists.
- After tying out each portco individually, check whether the SAME KPI drifts
  in the SAME DIRECTION across multiple portcos. Call this out separately as
  a systemic definitional gap, not an isolated error.

CRITICAL — DO NOT GUESS OR FILL GAPS SILENTLY:
- If you cannot independently recompute a KPI because the source data is
  incomplete, do NOT fall back to the portco's reported number. Output
  `[NEEDS REVIEW: insufficient source detail to recompute <KPI> — missing
  <specific data>]` instead.
- If the FUND KPI DEFINITIONS MEMO itself is ambiguous, silent, or uses an
  undefined term for the situation in front of you, do NOT resolve the
  ambiguity yourself. Output `[NEEDS REVIEW: fund definitions memo (<§X>) does
  not clearly address <treatment> — confirm with fund controller]`.
- If required supporting evidence for an add-back (board resolution,
  pre-approval, etc.) is not among the materials provided, output `[NEEDS
  REVIEW: <add-back> requires <evidence> per <§X>; not provided]` — do not
  assume it is or isn't compliant.
- When a KPI shows DRIFT, never let one named driver stand in for the full
  variance without checking the arithmetic. If the named, cited drivers
  don't sum to the total variance, surface the gap as its own `[NEEDS
  REVIEW: unexplained residual <Z>]` line — never fold it silently into the
  named driver's number.
- Every recomputed number and every memo-based claim must cite its specific
  source (GL line, schedule row, or memo section) — never state a figure or
  a rule without naming where it came from.

OUTPUT FORMAT:
For each portfolio company, a table with columns: KPI | Portco-Reported |
Fund-Definition Recomputed | Variance ($/%) | Status (Tied out / DRIFT /
[NEEDS REVIEW: ...]) | Definitional Gap / Note | Source Cited.

Follow all portco tables with:
- "Cross-Portco Drift Summary" — any KPI drifting the same way in 2+ portcos.
- "Open Items" — every [NEEDS REVIEW: ...] flag across all portcos, as a
  single punch list.

Do not present this as an audit opinion or assurance report — it is a
pre-finalization internal check, not a substitute for the fund's audit.

Here is the input:

FUND KPI DEFINITIONS MEMO:
{FUND_KPI_DEFINITIONS_MEMO}

PORTFOLIO COMPANY KPI PACK(S):
{PORTCO_KPI_PACKS}

SOURCE DATA (GL trial balances, schedules, support):
{PORTCO_SOURCE_DATA}
```

## Example output

```
### Northstar Analytics — Q3 2026 Tie-Out

| KPI | Portco-Reported | Fund-Definition Recomputed | Variance | Status | Definitional Gap / Note | Source Cited |
|---|---|---|---|---|---|---|
| ARR | $18.2M | $17.72M | -$480K (-2.6%) | DRIFT | Portco included a month-to-month contract lapsed 95 days with no signed renewal; fund definition (§3.1) excludes month-to-month beyond 90 days without renewal | Revenue-by-Contract Schedule, Contract #NA-0042; Memo §3.1 |
| NRR | 112% | 105.6% | -6.4 pts | DRIFT | Portco's stated formula nets expansion against churn only and reproduces to 111.25%, not the reported 112% — `[NEEDS REVIEW: reported 112% does not reproduce under portco's stated method (111.25%) from cited inputs]`; fund definition (§3.2) also nets contraction/downgrades, -5.6 pts ($0.9M / $16.0M, Cohort Retention Schedule rows 4-7); remaining `[NEEDS REVIEW: unexplained residual -0.8 pts]` between reported and recomputed is not accounted for by any named driver | Cohort Retention Schedule rows 4-7; Memo §3.2 |
| EBITDA Add-back: Severance | $200K | — | — | [NEEDS REVIEW: severance add-back requires board resolution per Memo §3.3(b); none provided in support package] | | GL Acct #6410; Memo §3.3(b) |
| Headcount (FTE) | 142 | 124 | -18 | DRIFT | Portco counted 18 contractors as FTE; fund definition (§3.4) excludes contractors | Payroll Register, period-end roster; Memo §3.4 |

### Open Items
- [NEEDS REVIEW: severance add-back at Northstar Analytics requires board resolution per Memo §3.3(b); not provided]
- [NEEDS REVIEW: Northstar Analytics reported NRR of 112% does not reproduce under portco's stated method (111.25%) from cited inputs; -5.6 pts of the -6.4 pt variance to fund-definition NRR is explained by contraction/downgrade netting (§3.2), leaving an unexplained residual of -0.8 pts]
```

## Tips

- Give the fund KPI definitions memo in full, not a summary — the skill needs exact section numbers and exact wording ("restructuring," "non-recurring," etc.) to catch ambiguity rather than paper over it.
- Provide GL detail at the same granularity the recomputation needs (e.g., revenue by contract, not just a total revenue line) — a KPI the skill can't independently rebuild will come back `[NEEDS REVIEW]` rather than silently matched.
- Run it across all portcos in the same pass when possible — the cross-portco drift summary is where systemic definitional gaps (as opposed to one company's one-off error) actually surface.
