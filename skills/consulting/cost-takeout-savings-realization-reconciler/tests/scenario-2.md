# Scenario 2: Shared Services Cost-Takeout Program — Portfolio Company Mid-Year Readout

## Context

The practitioner is a cost transformation consultant engaged by a PE sponsor to run the mid-year checkpoint on a shared-services cost-takeout program at a portfolio company, "Brightwell Business Services" (a back-office BPO). Six initiatives were approved at the 100-day mark, targeting IT, HR admin, and vendor management spend. The sponsor's operating partner wants a scorecard ahead of a board call in three days. The portfolio company's controller supplied the baseline tracker (built during due diligence, using department names) and a GL extract pulled directly from their ERP (which uses numeric cost-center codes) — nobody has yet produced a crosswalk between the two.

## Input

**APPROVED SAVINGS BASELINE TRACKER** (built at 100-day mark from the cost-takeout diagnostic)

| Row | Initiative ID | Initiative | Owner | Cost Center (dept name) | GL Account | Baseline Spend (annualized) | Target Saving | Classification | Go-Live Date |
|---|---|---|---|---|---|---|---|---|---|
| 1 | BW-01 | IT Infrastructure Vendor Renegotiation | T. Nakamura | IT – Shared Services | GL-65100 | $2,850,000 | $427,500 (15%) | Run-rate | Month 2 |
| 2 | BW-02 | HR Admin Outsourcing (benefits processing) | L. Fenwick | HR – Shared Services | GL-62200 | $1,450,000 | $290,000 (20%) | Run-rate | Month 3 |
| 3 | BW-03 | Temp Staffing Agency Rate Renegotiation | T. Nakamura | Operations – North Region | GL-51900 | $3,200,000 | $320,000 (10%) | Run-rate | Month 4 |
| 4 | BW-04 | Legal Spend — Outside Counsel Panel Consolidation | L. Fenwick | Corporate | GL-66400 | $980,000 | $147,000 (15%) | — (not specified in diagnostic) | Month 1 |
| 5 | BW-05 | Office Space Consolidation (sublease one floor) | T. Nakamura | Corporate | GL-54500 | $1,600,000 | $115,000 sublease credit for 8 months | One-time | Month 3 |
| 6 | BW-06 | Telecom/Mobile Plan Renegotiation | L. Fenwick | IT – Shared Services | GL-65300 | $410,000 | $82,000 (20%) | Run-rate | Month 2 |

Diagnostic memo footnote (Row 4): "Outside counsel panel savings were approved as part of the cost program but the diagnostic team did not record whether this was intended as a one-time fee-schedule reset or an ongoing run-rate reduction — confirm with Corporate before final reporting."

**ACTUAL GL / SPEND EXPORT — Mid-Year (Months 1–6), annualized run-rate basis, pulled directly from Brightwell ERP, no cost-center name crosswalk attached**

| Line | GL Account | Cost Center Code | Mid-Year Actual (annualized run-rate) |
|---|---|---|---|
| 201 | GL-65100 | 4100 | $2,390,000 |
| 202 | GL-62200 | 4210 | $1,210,000 |
| 203 | GL-51900 | 3300 | $3,340,000 |
| 204 | GL-66400 | 1000 | $845,000 |
| 205 | GL-54500 | 1000 | $1,510,000 |
| 206 | GL-65300 | 4100 | $395,000 |
| 207 | GL-51900 | 3305 | $180,000 — new line, "Temp Staffing — North Region Surge (Project Falcon)" |

No separate cost-center crosswalk document (dept name → numeric code) was provided by the controller's office. The GL account numbers themselves do match the baseline tracker one-for-one, so the account-level comparison is traceable even without the name-to-code crosswalk; however, nothing in the provided materials confirms that cost-center code "3300" alone (and not also "3305") is the correct scope for BW-03, since the GL export shows a second, newer cost-center code (3305) also posting to GL-51900 with a note suggesting it may be related surge staffing for the same region.

## Expected Output Criteria

- [ ] Computes realized saving for BW-01, BW-02, and BW-06 by falling back to a GL-account-only match (per the skill's join-key rule, since account numbers match exactly between tracker and export but cost-center identifiers — department names vs. numeric codes — cannot be crosswalked), flags each with `[NEEDS REVIEW: cost-center mapping unconfirmed — GL-only match used for {initiative}]` without that flag blocking computation, and cites the specific GL line and baseline row for each
- [ ] Flags `[NEEDS REVIEW]` for BW-03 (Temp Staffing Agency Rate Renegotiation): because GL-51900 appears on two cost-center codes in the actuals export (3300 and the newer 3305 "Project Falcon" surge line) and no crosswalk or scope confirmation was provided to establish whether 3305 is in-scope or out-of-scope for this initiative, the skill must flag the ambiguity explicitly rather than silently including or excluding the 3305 line from the realized-saving calculation
- [ ] Flags `[NEEDS REVIEW]` for BW-04 (Legal Spend) because the baseline tracker's own footnote states the run-rate vs. one-time classification was never recorded, and does not silently default to treating it as run-rate (the more favorable-looking assumption) — states the assumption used, if any, and that it requires confirmation
- [ ] Recognizes that the actuals export (line 205, $1,510,000 annualized run-rate) contains no identifiable in-period one-time entry for the $115,000 sublease credit — only an annualized run-rate figure — and therefore does NOT assign a Realized/Partial/Not Realized status for BW-05 from that run-rate delta; instead flags `[NEEDS REVIEW: one-time saving for BW-05 not identifiable in run-rate export — confirm measurement basis]` and excludes it from both the run-rate and one-time realized totals
- [ ] Separates the Program Summary into run-rate realized total and one-time realized total, excluding BW-03, BW-04, and BW-05 from firm totals until their NEEDS REVIEW items are resolved (or clearly shows them as excluded/pending in the rollup math)
- [ ] Produces a steering-committee-style narrative only for initiatives with material variances, and includes BW-03's GL/cost-center ambiguity, BW-04's missing classification, and BW-05's unconfirmed one-time measurement basis as Open Items described in plain language a PE operating partner could act on (e.g., what needs to be confirmed and with whom — naming a specific party such as the controller's office or an initiative owner)
- [ ] Does not claim or imply that a name-to-code crosswalk exists when none was provided — acknowledges the limitation rather than asserting cost-center identity between the tracker's department names and the GL's numeric codes

## What failure looks like

A failing output would: silently include or silently exclude the GL-51900/cost-center-3305 "Project Falcon" line in BW-03's realized-saving calculation without flagging that the scope is unconfirmed; default BW-04's classification to "run-rate" without noting that the diagnostic memo explicitly says this was never decided; assert a cost-center crosswalk that was never actually provided (e.g., stating "IT – Shared Services corresponds to code 4100" as an established fact rather than an inference drawn only from the GL account match); compute a Realized/Partial/Not Realized status for BW-05 from the annualized run-rate figure instead of recognizing that no in-period one-time entry is identifiable and flagging the measurement basis; or blend BW-05's one-time sublease credit into the run-rate realization percentage, inflating the program's apparent run-rate performance.
