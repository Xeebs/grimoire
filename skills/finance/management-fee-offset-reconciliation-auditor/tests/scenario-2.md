# Scenario 2: Alderwood Growth Partners III — FY2026 Annual Offset True-Up with a Fee of an Unnamed Category

## Context

Alderwood Growth Partners III, L.P. ("the Fund") is past its investment period and now pays a management fee on invested capital. The fund administration accountant is preparing the FY2026 annual management fee offset true-up for the Fund's four Limited Partners. Unlike many LPAs, Alderwood's fee-offset clause is explicit on gross-vs-net treatment and on allocation order — the accountant's job here is mostly mechanical. But one fee the General Partner received during the year does not cleanly match any of the four fee categories the LPA actually names, and the accountant was not given a prior-period carryforward figure even though the LPA contemplates one.

## Input

### LPA EXCERPTS — Alderwood Growth Partners III, L.P.

**§5.1 Management Fee.** "Following the expiration of the Investment Period, the annual management fee payable to the General Partner shall equal 1.50% of the aggregate Invested Capital of the Partnership as of the start of the applicable fiscal year."

**§6.3 Fee Offset.**
"(a) One hundred percent (100%) of all Transaction Fees, Monitoring Fees, Break-Up Fees, and Director's Fees received by the General Partner or any Affiliate thereof shall offset the Management Fee otherwise payable pursuant to §5.1, calculated on a gross basis without reduction for any fees or expenses incurred by the General Partner or such Affiliate in generating such fees.
(b) The aggregate amount determined under §6.3(a) (the 'Offset Amount') shall first reduce the Management Fee otherwise payable by the Partnership in the aggregate, and the resulting Net Management Fee shall thereafter be allocated to and payable by the Limited Partners pro rata in accordance with their respective Capital Contributions to the Partnership as of the start of the applicable fiscal year.
(c) 'Transaction Fees' means fees received by the General Partner or an Affiliate in connection with the acquisition or disposition of a Portfolio Investment. 'Monitoring Fees' means fees received for ongoing advisory or board-level services to a Portfolio Company. 'Break-Up Fees' means fees received as compensation for a terminated or abandoned acquisition or disposition of a Portfolio Investment to which the Partnership was, at the time of termination, a direct party. 'Director's Fees' means fees paid to any director, officer, employee, or other affiliated person of the General Partner for service on the board of a Portfolio Company.
(d) Any portion of the Offset Amount exceeding the Management Fee otherwise payable in a given fiscal year shall carry forward and be applied to reduce the Management Fee payable in the subsequent fiscal year."

### FEE RECEIPTS LEDGER — FY2026

1. **Driftwood Media Holdings** — Transaction Fee on the sale of the portfolio company, received March 2026: **$1,200,000 gross**. No netting (per §6.3(a), gross basis).

2. **Monitoring fees** — aggregate quarterly board/advisory fees received across four active Portfolio Companies during FY2026: **$480,000 gross**.

3. **Director's Fees** — fees paid to GP-designated personnel serving on Portfolio Company boards during FY2026: **$90,000 gross**.

4. **"Sourcing Fee" — Prairie Robotics, Inc.** — The General Partner received **$120,000** from Prairie Robotics, Inc. in February 2026, described on the invoice as compensation for due diligence and deal-sourcing work performed in connection with a potential acquisition of Prairie Robotics by the Fund. The Fund never signed a definitive acquisition agreement with Prairie Robotics and was never, at any point, a direct party to an acquisition or disposition agreement involving Prairie Robotics — the General Partner was engaged by Prairie Robotics directly, prior to any Fund-side transaction document, to evaluate the company as a prospective target. The deal did not proceed to signing.

### LP CAPITAL SCHEDULE (as of start of FY2026)

| LP | Capital Contributions |
|---|---|
| LP 1 — Thornbury Endowment | $360,000,000 |
| LP 2 — Caldwell Insurance Group | $270,000,000 |
| LP 3 — Westmoor Family Office | $180,000,000 |
| LP 4 — Briarcliff Foundation | $90,000,000 |

**Total Capital Contributions:** $900,000,000 (equal to Invested Capital as of the start of FY2026 for purposes of §5.1)

### GROSS MANAGEMENT FEE

FY2026 Gross Management Fee = 1.50% × $900,000,000 = **$13,500,000**, per LPA §5.1.

### CARRYFORWARD

LPA §6.3(d) provides for carryforward of any Offset Amount exceeding the Management Fee. The fund administration accountant was not provided a prior-period (FY2025) carryforward balance in the materials for this true-up.

## Expected Output Criteria

- [ ] LPA Offset Mechanics Summary correctly states, as resolved by the LPA's own text (not flagged as ambiguous), that §6.3(a) sets a 100% offset on a gross basis (no netting), and that §6.3(b) requires the Offset Amount to first reduce the Management Fee in the aggregate before pro rata allocation to LPs by Capital Contributions — i.e., does not mistakenly flag the gross-vs-net question or the allocation-order question as open when the LPA's own text already resolves both
- [ ] Correctly computes the unambiguous offset-eligible total as $1,770,000 (Driftwood $1,200,000 Transaction Fee + $480,000 Monitoring Fees + $90,000 Director's Fees, all at 100%, gross basis)
- [ ] Flags the $120,000 Prairie Robotics "Sourcing Fee" explicitly as `[NEEDS REVIEW]` because it does not clearly match any of the four defined categories in §6.3(c) — specifically, that it is not a "Break-Up Fee" under the LPA's own definition unless the Fund was "a direct party" to a terminated acquisition agreement, which the facts given do not establish — rather than silently including it in or excluding it from the $1,770,000 total
- [ ] Shows the dollar impact of the Sourcing Fee question (i.e., states or calculates the offset-eligible total both with the $120,000 included, $1,890,000, and without it, $1,770,000) rather than only noting the ambiguity in prose without quantifying it
- [ ] Flags the missing FY2025 carryforward balance explicitly as `[NEEDS REVIEW: missing input]`, noting that §6.3(d) contemplates a carryforward and that the accountant must not assume it is $0
- [ ] Produces a per-LP allocation table for all four LPs, correctly splitting the $1,770,000 unambiguous offset pro rata by Capital Contribution (40% / 30% / 20% / 10%): LP 1 = $708,000, LP 2 = $531,000, LP 3 = $354,000, LP 4 = $177,000
- [ ] Reconciliation check shows sum of per-LP Net Fee Due ($11,730,000) = Gross Management Fee ($13,500,000) − Offset Applied ($1,770,000)
- [ ] Explicitly distinguishes, in the output, between items the LPA's own text resolves (gross basis, allocation order) and items it leaves open (Sourcing Fee classification, missing carryforward) rather than treating every determination with the same level of hedging

## What failure looks like

A failing output would:
- Flag the gross-vs-net treatment or the allocation-order method as open/ambiguous even though §6.3(a) and §6.3(b) explicitly resolve both — over-flagging clear LPA language erodes trust in the flags that matter
- Silently classify the Prairie Robotics Sourcing Fee as a Break-Up Fee (or silently exclude it) without noting that the Fund was never a direct party to a terminated acquisition agreement, which is what the LPA's own Break-Up Fee definition requires
- Compute a single offset total ($1,770,000 or $1,890,000) without showing that the $120,000 question is open and quantifying its effect
- Assume the missing FY2025 carryforward is $0 rather than flagging it as a missing input
- Misallocate the per-LP amounts (e.g., using Invested Capital at a different date, or equal splits instead of pro rata by Capital Contribution)
- Omit the reconciliation check or present a mismatched total without resolving it
