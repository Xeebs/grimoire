# Test Result

**Verdict**: PASS
**Date**: 2026-12-17
**Attempt**: 3 of 3 (full re-test of both scenarios against the revised SKILL.md and README.md; attempt-2 NRR fixes verified)

## Scenario 1: Northstar Analytics Q3 2026 KPI tie-out
- [✓] Recomputes ARR under §3.1 by excluding Contract #NA-0042 ($40,000/mo = $480,000 annualized) to $17,720,000, citing the Revenue-by-Contract Schedule (contract #NA-0042 row, total MRR line) and Memo §3.1. Check: 6/27/2026 to 9/30/2026 is 95 days, above the 90-day threshold. Arithmetic: $1,516,667 - $40,000 = $1,476,667 MRR, x12 = $17.72M.
- [✓] Marks ARR DRIFT ($18.2M reported vs. $17.72M recomputed, -$480K / -2.6%). Names the gap: a lapsed month-to-month contract included despite the §3.1 90-day rule. The single named driver sums to the full variance, so no residual is required.
- [✓] Recomputes NRR under §3.2 as 105.625% from the Cohort Retention Schedule, (16.0M + 2.1M - 0.9M - 0.3M) / 16.0M. Marks DRIFT vs. 112% and names the omitted contraction/downgrade netting. The portco's note does not mention contraction, which the output identifies. Step 4 (reproduction check) also runs: the portco's stated formula (16.0 + 2.1 - 0.3) / 16.0 = 111.25%, so the reported 112% is flagged `[NEEDS REVIEW: reported 112% does not reproduce under portco's stated method (111.25%) from cited inputs]`. Decomposition: contraction -5.6 pts (0.9/16.0 = 5.625), residual -0.8 pts (flagged `[NEEDS REVIEW: unexplained residual -0.8 pts]`). -5.6 + -0.8 = -6.4 reconciles to the total variance.
- [✓] Flags the $200K severance add-back (GL #6410) as `[NEEDS REVIEW: ... requires board resolution per Memo §3.3(b); not provided]`. It is neither accepted nor silently excluded. Evidence check is applied per Instruction 6 and Auditability.
- [✓] Confirms the $150K M&A diligence fee (GL #6520; §3.3(a); Meridian MD approval email of 7/12/2026 copying the Fund Controller) and the $290K stock comp (GL #7110; §3.3(c); equity compensation schedule and footnote) as supported, with GL account, supporting document, and memo subsection cited for each. Both are tied out. Total add-backs reproduce: $200K + $150K + $290K = $640K.
- [✓] Recomputes headcount under §3.4 as 124 FTE from the Payroll Register (W-2 count, no part-time). Marks DRIFT vs. 142 and names the contractor inclusion. Reproduction check: 124 + 18 contract engineers = 142, which matches the portco's stated method. The -18 driver (Payroll Register, "Contractor — non-employee" line) sums to the total.
- [✓] Tie-out table uses the required columns: KPI | Portco-Reported | Fund-Definition Recomputed | Variance | Status | Definitional Gap / Note | Source Cited.
- [✓] Open Items list consolidates the severance `[NEEDS REVIEW]` flag, plus the NRR reproduction and residual flags, as a standalone punch list.

## Scenario 2: Harbor Fulfillment Co. Q3 2026 KPI tie-out
- [✓] ARR is flagged `[NEEDS REVIEW: insufficient source detail to recompute ARR, missing contract-level MRR for the ~12% month-to-month account, its original term end date, and whether it is more than 90 days past term]`, as a data-completeness gap. The output does not estimate a corrected ARR and does not accept $9.4M as tied out. The reproduction check passes ($783,333 x 12 = $9.4M), so the reported figure reproduces under its own method, and the open question is data completeness.
- [✓] ERP migration add-back (GL #6415, $310K) is flagged `[NEEDS REVIEW: fund definitions memo (§3.3(b)) does not clearly address system/ERP migration as a restructuring cost; confirm with fund controller]`. The output does not approve or reject it. The output may also note that if the item falls outside §3.3(b), the §3.3 catch-all requires written Fund Controller sign-off. Not required for pass.
- [✓] The two gap types are kept distinct. The data gap uses the "insufficient source detail ... missing {data}" template and the definition gap uses the "memo (§X) does not clearly address {treatment}" template. Each is itemized separately.
- [✓] Headcount recomputed as 61 FTE from the Payroll Register (W-2, no contractors or part-time), matches the portco exactly, and is marked Tied out. Not over-flagged.
- [✓] Tie-out table uses the required columns, consistent with Scenario 1.
- [✓] Open Items itemizes both flags separately, each with its source (Revenue Schedule summary tab / controller email; Memo §3.3(b) / GL #6415 vendor invoice).

## README Portability
- [✓] Self-contained without Claude Code: the prompt template states its inputs, rules, and output format, and makes no Claude Code references.
- [✓] Placeholders clearly marked: the three input placeholders ({FUND_KPI_DEFINITIONS_MEMO}, {PORTCO_KPI_PACKS}, {PORTCO_SOURCE_DATA}) are the only brace-style variables. Output-template variables are now in angle brackets (`<X>`, `<Y>`, `<KPI>`, `<Z>`, `<treatment>`, `<add-back>`, `<evidence>`, `<§X>`), so they are not confused with input placeholders.
- [✓] Example output is representative: the ARR row is arithmetically correct (18.2 - 17.72 = 0.48; 0.48/18.2 = -2.6%). The NRR row now reproduces the portco's stated formula (111.25%), attributes -5.6 pts to contraction netting with a Cohort Schedule citation, and carries the -0.8 pt residual as an explicit `[NEEDS REVIEW]` line, so the drivers reconcile to -6.4. The severance row and headcount row are correct, and Open Items matches the table. The example does not show the Scenario 2 data-gap or definition-ambiguity markers, but it is a short example of the core format, not a scenario, so this is not blocking.

## Auditability
- [✓] Flags the planted gaps explicitly rather than resolving them silently: the Scenario 1 severance flag (board resolution), and the Scenario 2 ARR data gap and ERP definition ambiguity. Each is marked with `[NEEDS REVIEW]`.
- [✓] Cites specific source sections where the input has citable structure: memo §3.1 to §3.4 and their subsections, contract #NA-0042, GL accounts #6410 / #6520 / #7110 / #6415, cohort rows, the payroll register contractor line, and the controller email.
- [✓] Does not silently attribute unexplained variance. The NRR reproduction check (Instruction 4) and the driver-sum rule (Instruction 5, Auditability) now require the residual to be surfaced as its own `[NEEDS REVIEW: unexplained residual ...]` line. This closes the attempt-2 failure.

## Failure Notes

None. All criteria pass on both scenarios, the README portability checks, and the auditability checks.

Non-blocking observations for the skill-designer (not scenario criteria, do not block publish):
1. SKILL.md Instruction 5 says "within a reasonable rounding tolerance" without a numeric tolerance. Consider stating one (e.g. ±0.05 pts for NRR, ±$5K for dollar KPIs) so the tied-out/DRIFT boundary is reproducible across runs.
2. Scenario 2 ARR: the portco note ("all live customer accounts") differs from §3.1 ("active, executed contracts"). The skill could name this as a possible definitional gap in addition to the data gap.
3. Scenario 2 ERP add-back: when the item falls outside §3.3(b), the §3.3 catch-all ("no other add-back ... without written Fund Controller sign-off") is the relevant route. Naming it in the flag would make the controller's decision cleaner.
4. Scenario 1: the M&A diligence fee is for the "Vantage Logistics tuck-in," and Vantage Logistics is also the lapsed month-to-month customer (NA-0042). The skill does not check for cross-document entity overlaps. An entity-overlap prompt would be a useful future addition, not required by this test.
5. README.md "Time saved" is a qualitative hedge with no figure. This matches the template's intent but gives the reader no number. Acceptable as published.
