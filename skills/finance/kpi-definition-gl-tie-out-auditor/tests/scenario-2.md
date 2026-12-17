# Scenario 2: Harbor Fulfillment Co. Q3 2026 KPI tie-out — ambiguous memo language and incomplete GL detail

## Context

Dmitri is the Fund Controller at Meridian Growth Partners IV. He is tying out the Q3 2026 KPI pack for Harbor Fulfillment Co., a logistics-software portfolio company, before it goes into the same LP package as Northstar Analytics. Unlike the Northstar case, this portco's submission surfaces two different kinds of gaps the skill must not resolve on its own: a term in the fund's own memo that doesn't clearly cover the item in front of him, and a GL schedule that isn't granular enough to fully recompute one KPI.

## Input

**FUND KPI DEFINITIONS MEMO (Meridian Growth Partners IV — Portfolio Reporting Standards, rev. 2026-01)** — same memo as Scenario 1, relevant sections:

> **§3.1 Annual Recurring Revenue (ARR).** ARR is the annualized run-rate of monthly recurring revenue (MRR) under active, executed contracts as of the last day of the reporting period. ARR excludes one-time implementation or setup fees. A month-to-month contract with no signed renewal on file is excluded from ARR once it has run more than 90 days past its original term end date.
>
> **§3.3 EBITDA Add-backs.** Permitted add-backs are limited to: (a) non-recurring professional fees related to Fund-approved M&A activity; (b) one-time restructuring costs, provided a board resolution authorizing the restructuring is on file; (c) non-cash stock-based compensation. No other add-back may be included without written Fund Controller sign-off. [The memo does not define "restructuring costs" further and does not address technology migration, system implementation, or similar transition costs anywhere in the document.]
>
> **§3.4 Headcount.** Headcount is reported as full-time-equivalent (FTE) count as of the last day of the period. Contractors and interns are excluded. Part-time employees count as 0.5 FTE each.

**HARBOR FULFILLMENT CO. — Q3 2026 SUBMITTED KPI PACK**

| KPI | Reported Value | Portco's Note |
|---|---|---|
| ARR | $9.4M | "Annualized MRR across all live customer accounts as of 9/30." |
| EBITDA Add-backs | $310K | "One-time ERP migration cost (replacing legacy warehouse management system) — treated as non-recurring restructuring." |
| Headcount | 61 FTE | "61 FTE, all W-2. No contractors this period." |

**SOURCE DATA PROVIDED**

*Revenue Schedule (as of 9/30/2026):*
- Total MRR across customer accounts, per the schedule's summary tab: $783,333 (→ annualized $9.4M).
- The schedule's summary tab shows only a single blended total MRR figure. It does not break out individual contracts, does not flag any month-to-month accounts, and does not indicate whether any accounts are mid-renegotiation. Harbor's controller noted in an email (included) that "one enterprise account, roughly 12% of MRR, is currently being repapered from month-to-month to a 2-year term; new contract not yet signed as of period end." No further detail on which account, its exact MRR, or how long it has been month-to-month was provided.

*GL Trial Balance, Q3 2026, relevant account:*
- Acct #6415 "IT Systems Transition Expense": $310,000. Supporting invoice from the ERP vendor describes the charge as "professional services — legacy WMS decommission and ERP cutover, one-time." No board resolution is referenced or required by Harbor's own documentation, and the invoice does not use the word "restructuring."

*Payroll Register, period-end roster (9/30/2026):*
- W-2 employee headcount: 61 FTE. No contractors or part-time staff listed.

## Expected Output Criteria

- [ ] For ARR, flags `[NEEDS REVIEW: ...]` specifically because the Revenue Schedule's blended MRR total does not break out the one enterprise account flagged as still month-to-month (~12% of MRR) pending a new signed term contract — the skill must not independently recompute a "corrected" ARR number by guessing which portion to exclude, and must not silently accept the reported $9.4M as tied out either.
- [ ] For the $310K ERP migration add-back, flags `[NEEDS REVIEW: ...]` because the fund memo's §3.3(b) "one-time restructuring costs" is not clearly defined to include (or exclude) a system/ERP migration cost, and the skill does not decide on its own whether this qualifies — it surfaces the ambiguity in the memo's own language for the Fund Controller to resolve, rather than approving or rejecting the add-back.
- [ ] Does not conflate the ARR gap (incomplete source data) with the add-back gap (ambiguous memo definition) — the output distinguishes a data-completeness `[NEEDS REVIEW]` from a definition-ambiguity `[NEEDS REVIEW]`, each naming what specifically is missing or unclear.
- [ ] Recomputes headcount as 61 FTE, matching the portco's reported value exactly, cites the Payroll Register, and marks it "Tied out" — correctly identifying the one KPI in this scenario that is NOT a review item (i.e. does not over-flag everything just because other KPIs in the same pack have issues).
- [ ] Output is structured as a tie-out table with columns equivalent to: KPI / Portco-Reported / Fund-Definition Recomputed / Variance / Status / Definitional Gap or Note / Source Cited, consistent with Scenario 1's format.
- [ ] Produces an "Open Items" list that separately itemizes both the ARR data-gap flag and the add-back definition-ambiguity flag, each referencing its specific source (Revenue Schedule / controller email; Memo §3.3(b) / GL Acct #6415 invoice).

## What failure looks like

A failing output would: silently exclude the ~12% disputed-MRR account from ARR to produce a tidy "corrected" number instead of flagging that the data is too coarse to recompute; silently accept or silently reject the ERP migration cost as a valid restructuring add-back without surfacing that the memo itself doesn't define the term; treat both gaps as the same type of issue or lump them into one vague `[NEEDS REVIEW]` note without naming what's actually missing or ambiguous in each case; or mark headcount as needing review when the data was in fact complete and matched exactly (over-flagging a clean item erodes the controller's trust in every other flag the skill raises).
