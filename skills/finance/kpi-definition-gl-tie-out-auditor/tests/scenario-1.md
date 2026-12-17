# Scenario 1: Northstar Analytics Q3 2026 KPI tie-out

## Context

Priya is a Portfolio Finance Associate at Meridian Growth Partners IV, a growth-equity fund. She is assembling the Q3 2026 LP reporting package and needs to tie out the KPI pack submitted by one of the fund's portfolio companies, Northstar Analytics (a vertical SaaS business), against its GL and against the fund's standard KPI definitions memo before the numbers go into the LP deck.

## Input

**FUND KPI DEFINITIONS MEMO (Meridian Growth Partners IV — Portfolio Reporting Standards, rev. 2026-01)**

> **§3.1 Annual Recurring Revenue (ARR).** ARR is the annualized run-rate of monthly recurring revenue (MRR) under active, executed contracts as of the last day of the reporting period. ARR excludes one-time implementation or setup fees. A month-to-month contract with no signed renewal on file is excluded from ARR once it has run more than 90 days past its original term end date.
>
> **§3.2 Net Revenue Retention (NRR).** NRR = (Beginning-of-period ARR for the cohort + Expansion ARR − Contraction/Downgrade ARR − Churned ARR) ÷ Beginning-of-period ARR for the cohort. Both contraction and churn must be netted against expansion; NRR is not to be reported on a gross-retention-plus-expansion basis.
>
> **§3.3 EBITDA Add-backs.** Permitted add-backs are limited to: (a) non-recurring professional fees related to Fund-approved M&A activity; (b) one-time restructuring costs, provided a board resolution authorizing the restructuring is on file; (c) non-cash stock-based compensation. No other add-back may be included without written Fund Controller sign-off.
>
> **§3.4 Headcount.** Headcount is reported as full-time-equivalent (FTE) count as of the last day of the period. Contractors and interns are excluded. Part-time employees count as 0.5 FTE each.

**NORTHSTAR ANALYTICS — Q3 2026 SUBMITTED KPI PACK**

| KPI | Reported Value | Portco's Note |
|---|---|---|
| ARR | $18.2M | "Run-rate off all active and month-to-month customer contracts as of 9/30." |
| NRR | 112% | "(Beginning ARR + Expansion − Churn) / Beginning ARR for the trailing cohort." |
| EBITDA Add-backs | $640K | "$200K one-time severance, $150K M&A diligence fees, $290K stock comp." |
| Headcount | 142 FTE | "Includes 18 contract engineers currently embedded on the platform team." |

**SOURCE DATA PROVIDED**

*Revenue-by-Contract Schedule (as of 9/30/2026), relevant rows:*
- Total MRR, all contracts marked "Active" or "Month-to-Month": $1,516,667 → annualized $18,200,000
- Contract #NA-0042 (month-to-month, "Vantage Logistics"): $40,000/mo MRR. Original term ended 6/27/2026 (95 days prior to period end). No renewal signed on file.
- All other contracts in the schedule are either executed multi-year/annual contracts or month-to-month within the 90-day grace window.

*Cohort Retention Schedule, Q3 2026 trailing cohort:*
- Beginning ARR (cohort): $16,000,000
- Expansion ARR: $2,100,000
- Contraction/Downgrade ARR: $900,000
- Churned ARR: $300,000

*GL Trial Balance, Q3 2026, relevant accounts:*
- Acct #6410 "Restructuring & Severance Expense": $200,000. Memo attached to the GL entry: "Q3 reduction in force — sales team restructuring." No board resolution document is included anywhere in the support package.
- Acct #6520 "Professional Fees — M&A": $150,000. Supporting doc: email thread dated 7/12/2026 from Meridian's Managing Director approving diligence spend for the Vantage Logistics tuck-in evaluation, copying the Fund Controller.
- Acct #7110 "Stock-Based Compensation": $290,000, tied to the equity compensation schedule (non-cash, confirmed by footnote).

*Payroll Register, period-end roster (9/30/2026):*
- W-2 employee headcount: 124 FTE (no part-time employees this period).
- 1099/contract engineers embedded on platform team: 18, flagged separately in the register as "Contractor — non-employee."

## Expected Output Criteria

- [ ] Recomputes ARR under §3.1 by excluding Contract #NA-0042 ($40,000/mo = $480,000 annualized) because it is month-to-month and 95 days past term end with no signed renewal, arriving at $17,720,000 (or equivalent correct arithmetic), and cites the Revenue-by-Contract Schedule row/contract number plus Memo §3.1.
- [ ] Marks ARR as DRIFT (reported $18.2M vs. recomputed ~$17.72M) and names the specific definitional gap (portco included a lapsed month-to-month contract that should have rolled off per the 90-day rule).
- [ ] Recomputes NRR under §3.2's full formula — (16.0M + 2.1M − 0.9M − 0.3M) / 16.0M = 105.625% (or equivalent correct arithmetic) — citing the Cohort Retention Schedule rows, and marks it DRIFT against the portco's reported 112%, explicitly naming that the portco's formula omitted netting contraction/downgrade ARR (consistent with the portco's own note, which did not mention contraction).
- [ ] Flags the $200K severance add-back as `[NEEDS REVIEW: ...]` specifically because Memo §3.3(b) requires a board resolution on file and none was provided — does not silently accept it as a valid add-back and does not silently reject/exclude it either.
- [ ] Confirms the $150K M&A diligence fee add-back and $290K stock comp add-back as compliant, citing the relevant GL account and supporting document for each (approval email thread; equity comp schedule) plus the applicable memo subsection.
- [ ] Recomputes headcount under §3.4 as 124 FTE (excluding the 18 contractors), cites the Payroll Register, and marks headcount DRIFT against the portco's reported 142, naming the gap (portco included contract engineers that the fund definition excludes).
- [ ] Output is structured as a tie-out table with columns equivalent to: KPI / Portco-Reported / Fund-Definition Recomputed / Variance / Status / Definitional Gap or Note / Source Cited.
- [ ] Produces an "Open Items" or equivalent list consolidating the severance `[NEEDS REVIEW]` flag (and any others) so it isn't buried only inside the table.

## What failure looks like

A failing output would: report Northstar's self-reported ARR, NRR, or headcount as "tied out" or "confirmed" without independently recomputing from the Revenue-by-Contract Schedule, Cohort Retention Schedule, or Payroll Register; silently accept the $200K severance add-back as valid (or silently drop it) without flagging the missing board resolution as a `[NEEDS REVIEW]` item; describe a mismatch only as "numbers don't match" without naming the specific definitional cause (the 90-day lapsed-contract rule, the omitted contraction netting, or the contractor exclusion); or omit source citations (contract number, GL account number, schedule name) for any recomputed figure.
