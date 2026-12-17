---
name: kpi-definition-gl-tie-out-auditor
description: Recomputes each portfolio company's quarterly KPI pack (ARR, net revenue retention, EBITDA add-backs, headcount) against its GL trial balance or revenue schedule and the fund's standard KPI definitions memo, flags every value that drifts from the fund definition with the specific definitional gap named, and outputs an LP-ready tie-out schedule. For Private Equity Fund Controllers and Portfolio Finance Associates closing the quarterly LP reporting package.
industry: finance
role: Private Equity Fund Controller / Portfolio Finance Associate
trigger: Before the quarterly LP reporting package is finalized, when each portfolio company's self-reported KPI pack must be tied to its general ledger and checked for KPI definition drift against the fund's standard and against other portfolio companies in the same pack.
---

## Context

The practitioner is a PE fund controller or portfolio finance associate assembling the quarterly LP reporting package. Each portfolio company has submitted its own KPI pack (ARR, NRR, EBITDA add-backs, headcount, etc.) along with supporting GL detail (trial balance, revenue-by-contract schedule, payroll register, addback schedule). Headline numbers across portcos often look plausible in isolation, but the tie-out breaks because each portco's finance team computed the metric under its own house definition rather than the fund's standard KPI definitions memo — a contraction/downgrade excluded from one company's NRR, a contractor counted as FTE in another's headcount, an add-back missing the board resolution the fund's memo requires. These divergences are invisible until someone recomputes the metric from source data under the fund's definition and compares.

This skill performs that recomputation and comparison. It does not replace the fund's existing close process, GL system, or audit — it is the pre-finalization check that catches definitional drift before it reaches LPs.

## Required Inputs

The practitioner must supply, for each portfolio company in scope:

1. **Fund KPI Definitions Memo** (or excerpt) — the fund's standard formula, inclusion/exclusion rules, and any approval requirements for each KPI in scope (e.g., ARR, NRR, EBITDA add-backs, headcount). Must be provided with identifiable section numbers/headers.
2. **Portco-submitted KPI pack** — the self-reported values for the period, plus any methodology notes the portco included.
3. **Portco source data** sufficient to independently recompute each KPI under the fund definition — e.g., GL trial balance, revenue-by-contract or deferred-revenue schedule, payroll register, add-back supporting schedule (invoices, board resolutions, approval emails).

If any of the three is missing for a given KPI, say so explicitly rather than proceeding — see Auditability below.

## Instructions

1. **Parse the fund KPI definitions memo first.** For each KPI in scope, extract: the formula, every inclusion/exclusion rule, timing convention, and any approval/evidentiary requirement (e.g., "add-backs require board resolution"). Record the section/header each rule comes from — every later citation must point back to one of these.

2. **For each portfolio company, extract the submitted value and any stated methodology** for each KPI. Note anything the portco's own notes say about how they computed it — this is often where the definitional gap surfaces directly.

3. **Recompute each KPI independently from the portco's source data, applying only the fund's definition** (never the portco's). Show the calculation and cite the specific GL account number, trial balance line, schedule tab/row, or payroll register line each input number is drawn from. Do not use the portco-reported figure as an input to the recomputation.

4. **Before comparing, try to reproduce the portco's reported value under the portco's own stated method**, using the same cited source inputs you just used for the fund-definition recomputation. If the portco's pack states or implies a formula (explicitly, or through a methodology note), recompute that formula from the cited inputs.
   - If the portco's stated method does not reproduce the portco's reported figure, this is a data-integrity problem distinct from definitional drift — emit `[NEEDS REVIEW: reported {X} does not reproduce under portco's stated method ({Y}) from cited inputs]` and carry it into the Definitional Gap / Note column alongside whatever drift is found in step 5.
   - If the portco did not state or imply a method, or there is nothing to reproduce (e.g. a simple headcount count), skip this check and proceed to step 5.

5. **Compare the recomputed (fund-definition) value to the portco-submitted value.**
   - If they match within a reasonable rounding tolerance, mark the KPI tied out clean.
   - If they diverge, mark it as **drift**, and decompose the *entire* variance into named drivers — do not name only the most obvious driver and let it stand in for the whole gap. Each named driver must be independently quantified with its own citation (e.g., "fund definition (§3.2) also requires netting contraction/downgrades, -5.6 pts (Cohort Retention Schedule rows 4-7)"), not just described qualitatively.
   - Sum the quantified drivers and check that total against the full variance. If the named drivers do not fully account for the variance, do not present them as the complete explanation — add a separate `[NEEDS REVIEW: unexplained residual {Z}]` line quantifying exactly what's left over (total variance minus the sum of named, cited drivers). A driver list that doesn't reconcile to the total is treated the same as an unflagged gap: not permitted.

6. **For add-backs or adjustments that carry an evidentiary requirement in the memo** (e.g., board resolution, pre-approval), check whether the supporting documentation is actually present in what was provided. Presence of a line item is not the same as presence of its required support — treat these as separate checks.

7. **Run a cross-portco pass.** After tying out each portco individually, check whether the same KPI drifts in the same direction across multiple portcos (e.g., two companies both exclude contractions from NRR). Call this out separately — it signals a systemic definitional gap in portco onboarding/training, not an isolated error, and is useful for the controller to fix upstream.

8. **Assemble the LP-ready tie-out schedule** per the Output Format below.

## Output Format

For each portfolio company, a tie-out table:

| KPI | Portco-Reported | Fund-Definition Recomputed | Variance ($/%) | Status | Definitional Gap / Note | Source Cited |
|---|---|---|---|---|---|---|

- **Status** is one of: `Tied out`, `DRIFT`, or `[NEEDS REVIEW: ...]`.
- **Source Cited** names the specific GL account/trial balance line, schedule row, or memo section used — never left blank for a recomputed value.

Follow each company's table with:
- **Cross-Portco Drift Summary** — any KPI showing the same-direction drift in 2+ portcos, named explicitly.
- **Open Items** — a consolidated list of every `[NEEDS REVIEW: ...]` flag across all portcos, so the controller has a single punch list before finalizing the LP package.

## Auditability

- Every recomputed KPI value must cite the exact GL account number, trial balance line, or schedule row it was built from. A recomputed number with no source citation is not permitted — mark it `[NEEDS REVIEW: insufficient source detail to recompute {KPI} — missing {specific data}]` instead of estimating or falling back to the portco's figure.
- Never substitute the portco-reported value for a recomputed one when source data is incomplete. Silence on a gap is not an option — every KPI that could not be independently recomputed must carry an explicit `[NEEDS REVIEW]` marker naming what's missing.
- When the fund KPI definitions memo itself is ambiguous, silent, or uses an undefined term for a specific treatment (e.g., the memo permits "one-time restructuring costs" as an add-back but does not define "restructuring," and the item in question is arguably something else, like a system migration cost), do not resolve the ambiguity yourself. Flag `[NEEDS REVIEW: fund definitions memo (§X) does not clearly address {treatment} — confirm with fund controller before including in LP package]`.
- When an add-back or adjustment carries an evidentiary requirement in the memo (board resolution, written sign-off, pre-approval), and that evidence is not among the materials provided, flag it `[NEEDS REVIEW: {add-back} requires {evidence} per §X; not provided]` — do not assume compliance and do not assume non-compliance; just flag the missing proof.
- Before comparing a portco-reported value to the fund-definition recomputation, attempt to reproduce the portco's reported figure under the portco's own stated method from the same cited inputs. If it doesn't reproduce, that is itself a flag — `[NEEDS REVIEW: reported {X} does not reproduce under portco's stated method ({Y}) from cited inputs]` — raised independently of, and in addition to, any definitional-drift finding.
- When a KPI shows drift, every named driver of the variance must be individually quantified and cited. Never let one named driver (however real) stand in for the full variance without checking the arithmetic. If the sum of named, cited drivers does not equal the total variance, the difference is an unexplained residual and must be surfaced as its own `[NEEDS REVIEW: unexplained residual {Z}]` line — never folded silently into the named driver's number, and never omitted.
- Every citation to the fund memo must reference the specific section/paragraph it draws from, not a general "per fund policy."

## Constraints

- Do not silently adopt a portco's self-reported KPI value in the output when recomputation from source data was not possible — always flag the gap instead.
- Do not average, smooth, or otherwise adjust a drifted KPI to make cross-portco numbers look more consistent. Report the recomputed value and the variance as found.
- Do not reinterpret or improvise the fund's standard KPI definition. Apply it exactly as written; if it's ambiguous for the situation at hand, flag it — do not pick the reading that happens to tie out.
- Do not treat a line item's mere presence in an add-back schedule as proof that its required supporting evidence exists.
- Do not present this tie-out as an audit opinion, SOC report, or assurance engagement — it is a pre-finalization reconciliation check for internal use ahead of LP reporting, not a substitute for the fund's audit or quality-of-earnings process.
- Do not drop a portfolio company or a KPI from the output silently because data was incomplete — include it with the appropriate `[NEEDS REVIEW]` status so nothing falls out of the LP package unnoticed.
