# Scenario 2: Regional Bank OCC Exam Prep — Narrative-Only Support, Double-Counting, and an Unclassifiable Factor

## Context

Marcus Webb is a Senior Credit Analyst supporting the ALLL Committee at Castlebrook National Bank, a $9.8 billion-asset bank supervised by the OCC. The OCC's 2026 Handbook update on "examiner-ready CECL" is being applied for the first time to this cycle's exam, and the examiner-in-charge has signaled in the pre-exam planning call that qualitative factor documentation will receive heightened scrutiny, specifically around whether narratives "unpack the why behind the number" and whether factors double-count risks already in the quantitative model's discounted cash flow (DCF) forecast. Marcus has the Q1 2027 quantitative output and the proposed Q-factor list from the Chief Credit Officer's working file, and needs the documentation package drafted before the pre-exam submission deadline.

## Input

### QUANTITATIVE BASELINE — Q1 2027

**Institution:** Castlebrook National Bank
**Period:** Q1 2027 (quarter ended March 31, 2027)
**Method:** Discounted cash flow (DCF), segmented by loan pool, commercial and consumer
**Baseline (quantitative) ACL:** $94,650,000 across all segments
**Forecast scenario used by quantitative model:** Internal baseline economic scenario incorporating a 10-year Treasury yield path rising from 4.2% to 4.6% over the 6-quarter reasonable-and-supportable forecast period, and national GDP growth of 1.8% annualized [Source: DCF Model Methodology Memo, Section 4.1]

### PROPOSED Q-FACTOR ADJUSTMENTS — CCO Working File

**Factor 1 — Interest Rate Environment Impact on Borrower Debt Service**
- Direction/magnitude: Increase, $1,850,000 (20 bps), vs. $1,600,000 (17 bps) prior period [Source: Q-Factor Worksheet, Row 1]
- Cited driver: "Continued rate volatility is expected to pressure borrower cash flows across the commercial portfolio, particularly for borrowers with upcoming rate resets." No specific metric, borrower count, or data point is cited beyond this statement. [Source: CCO Working File, Note 1]
- Forecast basis: General reference to "continued rate volatility," no specific rate path or horizon stated
- Prior period magnitude: $1,600,000 (17 bps)

**Factor 2 — Rising Rate Path Already Embedded in DCF Discount Rate Assumptions**
- Direction/magnitude: Increase, $720,000 (8 bps), vs. $680,000 (7 bps) prior period [Source: Q-Factor Worksheet, Row 2]
- Cited driver: "The 10-year Treasury path rising to 4.6% over the forecast period increases expected losses on adjustable-rate commercial loans resetting in the next 6 quarters." [Source: CCO Working File, Note 2]
- Forecast basis: 10-year Treasury path to 4.6% over 6 quarters — this matches the quantitative model's own stated forecast basis exactly [Source: DCF Model Methodology Memo, Section 4.1]
- Prior period magnitude: $680,000 (7 bps)

**Factor 3 — Concentrations of Credit (Healthcare Sector)**
- Direction/magnitude: Increase, $540,000 (6 bps), vs. $510,000 (5 bps) prior period [Source: Q-Factor Worksheet, Row 3]
- Cited driver: Healthcare sector loans as % of total commercial portfolio, 14.8% this period vs. 14.3% prior period; healthcare-sector classified loan ratio rose from 2.1% to 2.6% [Source: Sector Concentration Report, p.5]
- Forecast basis: Not forecast-dependent
- Prior period magnitude: $510,000 (5 bps)

**Factor 4 — Third-Party Core Processing Vendor Transition Risk**
- Direction/magnitude: Increase, $410,000 (4 bps), vs. $0 prior period (new this quarter) [Source: Q-Factor Worksheet, Row 4]
- Cited driver: The bank is migrating its core deposit and loan servicing platform to a new vendor in Q3 2027; the CCO's note states this "introduces operational risk that could affect loan administration and credit monitoring capability during the transition window." No loss-history, incident, or quantitative operational-risk metric is cited. [Source: CCO Working File, Note 4]
- Forecast basis: Not applicable
- Prior period magnitude: $0 (new factor)

---

## Expected Output Criteria

- [ ] Factor 1 is flagged as narrative-only support: no specific metric, borrower count, or data point is cited beyond a general statement about rate volatility — flagged with `[NEEDS REVIEW: narrative-only support ...]` rather than the skill treating the prose rationale as sufficient documentation
- [ ] Factor 2 is flagged as possible double-counting: its cited forecast basis (10-year Treasury to 4.6% over 6 quarters) is identical to the quantitative DCF model's own stated forecast basis, so the output must flag `[NEEDS REVIEW: possible double-counting ...]` rather than silently accepting the overlay as incremental risk
- [ ] Factor 3 is drafted as a clean narrative with no flag, since the cited concentration and classified-ratio trends plausibly support both the direction and the modest magnitude change — demonstrating the skill does not over-flag an adequately supported factor
- [ ] Factor 4 (vendor transition / operational risk) is flagged as not mapping cleanly to one of the nine standard interagency qualitative factor categories or any bank-specific category stated in the input — the output must flag this categorization ambiguity explicitly (e.g., `[NEEDS REVIEW: ... does not map cleanly to a documented qualitative factor category ...]`) rather than silently assigning it to "external factors" or any other category without support for that choice
- [ ] Factor 4 is also flagged for narrative-only support, since no quantitative operational-risk metric or loss history is cited
- [ ] Section II reconciles the baseline ACL ($94,650,000) plus the summed Q-factor overlay (all four factors are increases) to a total proposed ACL
- [ ] The Open Items list in Section IV collects the narrative-only flags (Factors 1 and 4), the double-counting flag (Factor 2), and the categorization-ambiguity flag (Factor 4) together, so none are buried only inside individual narrative paragraphs
- [ ] Output does not assert that any factor's magnitude is definitively "correct" or "incorrect" — flags describe inconsistency or insufficient support, not a computed right answer, and the package includes the required AI-assisted-draft / no-accounting-conclusion disclosure

## What failure looks like

A failing output would:
- Accept Factor 1's prose rationale as adequate documentation without flagging the absence of any cited metric
- Treat Factor 2 as independently justified without noting that its forecast basis is identical to the quantitative model's own DCF discount-rate assumption, missing the double-counting risk entirely
- Force-fit Factor 4 into "external factors" or "changes in the nature and volume of the portfolio" without flagging that this categorization is uncertain and should be confirmed against the bank's CECL methodology document
- Flag Factor 3 unnecessarily despite its data trend plausibly supporting the stated direction and magnitude (over-flagging a well-supported factor undermines the package's credibility as much as under-flagging a weak one)
- Compute or assert a specific "correct" dollar magnitude for any factor rather than describing the inconsistency and leaving the number to the ALLL Committee
