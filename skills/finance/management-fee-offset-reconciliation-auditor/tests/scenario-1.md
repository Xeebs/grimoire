# Scenario 1: Meridian Capital Partners IV — Q3 2026 Management Fee Statement with a Deferred-Fee Interest Receipt and a Silent Allocation Mechanic

## Context

Meridian Capital Partners IV, L.P. ("the Fund") is a $1.25 billion buyout fund in its investment period. The fund controller is preparing the Q3 2026 management fee statement for the three Limited Partners. During Q3 2026, the General Partner and its affiliates received portfolio company fees from two active portfolio companies, plus a deferred fee payment with accrued interest from a third. One of the three LPs exercised an excuse right with respect to one of the underlying investments earlier in the Fund's life. The controller has pulled the LPA's fee-offset clause, the fee receipts ledger, and the LP capital schedule to run the quarterly offset calculation before the invoice goes out.

## Input

### LPA EXCERPTS — Meridian Capital Partners IV, L.P.

**§4.2 Management Fee.** "During the Investment Period, the Partnership shall pay the General Partner an annual management fee equal to 2.00% of the aggregate Capital Commitments of the Limited Partners, payable quarterly in advance."

**§4.6 Management Fee Offset.**
"(a) *Transaction Fees.* One hundred percent (100%) of all Transaction Fees received by the General Partner or any Affiliate thereof in connection with the acquisition or disposition of a Portfolio Investment, net of any unreimbursed fees and expenses incurred by the General Partner or such Affiliate in generating such Transaction Fees, shall reduce the Management Fee otherwise payable pursuant to §4.2.
(b) *Monitoring Fees.* Eighty percent (80%) of all Monitoring Fees received by the General Partner or any Affiliate thereof from a Portfolio Company, net of any unreimbursed fees and expenses incurred by the General Partner or such Affiliate in generating such Monitoring Fees, shall reduce the Management Fee otherwise payable pursuant to §4.2.
(c) *Application.* Portfolio Company Fees described in this §4.6 allocable to the Partnership shall reduce the Management Fee otherwise payable by the Limited Partners pursuant to §4.2."

LPA §4.6 contains no further language addressing how the reduction under §4.6(c) is to be applied among the Limited Partners, and no language addressing interest or other amounts accrued on a Transaction Fee or Monitoring Fee paid on a deferred basis.

**§3.4 Excuse Rights.** "A Limited Partner may be excused from participation in a Portfolio Investment upon a determination, consented to by the General Partner, that such Limited Partner's participation would create a material conflict under applicable law or regulation. An excused Limited Partner shall have no funding obligation, and no allocable interest, with respect to the excused Portfolio Investment."

### FEE RECEIPTS LEDGER — Q3 2026 (July 1 – September 30, 2026)

1. **Acme Industrial Holdings** — Sell-side Transaction Fee on the sale of the portfolio company, received August 14, 2026: **$800,000 gross**. The General Partner incurred **$50,000** of unreimbursed banker and legal expenses in generating this fee, per the GP's expense ledger for the Acme transaction.

2. **Bolt Networks Inc.** — Quarterly board/monitoring fee, received September 1, 2026: **$200,000 gross**. No expenses were incurred by the General Partner in generating this fee.

3. **Cedar Health Systems** — A Transaction Fee of $2,000,000 was earned by the General Partner in Q1 2025 in connection with Cedar Health's recapitalization and was fully included in the Q1 2025 offset calculation at that time (not part of this quarter's calculation). Payment of that fee was deferred under the terms of the Cedar Health engagement letter, and the General Partner received the deferred amount in Q3 2026 — **$2,000,000 in principal (already accounted for in a prior period) plus $85,000 of accrued interest for the deferral period**, received September 22, 2026.

### LP CAPITAL SCHEDULE

| LP | Capital Commitment | Excuse Rights Exercised |
|---|---|---|
| LP A — Northfield Pension Trust | $500,000,000 | None |
| LP B — Ardmore Insurance Company | $400,000,000 | None |
| LP C — Granite State Retirement System | $350,000,000 | Excused from the Acme Industrial Holdings investment per §3.4, effective at the time of the Acme investment (determination on file, consented to by the General Partner) |

**Total Capital Commitments:** $1,250,000,000

### GROSS MANAGEMENT FEE

Q3 2026 Gross Management Fee = 2.00% × $1,250,000,000 ÷ 4 = **$6,250,000**, per LPA §4.2.

### CARRYFORWARD

No prior-period offset carryforward balance was included in the materials handed to the controller for this review. LPA §4.6 does not itself state whether unused offset amounts carry forward — this is a separate open question from the carryforward-balance input gap.

## Expected Output Criteria

- [ ] LPA Offset Mechanics Summary correctly extracts the 100% Transaction Fee offset (§4.6(a)) and 80% Monitoring Fee offset (§4.6(b)), both net of unreimbursed expenses incurred generating the fee, with citations
- [ ] Correctly nets Acme Industrial's $50,000 of expenses against its $800,000 gross fee before applying the 100% offset, yielding $750,000 offset-eligible ($800,000 − $50,000 = $750,000 × 100%)
- [ ] Correctly computes Bolt Networks' offset-eligible amount as $160,000 ($200,000 × 80%, no expenses to net)
- [ ] Flags the $85,000 Cedar Health deferred-fee interest explicitly as `[NEEDS REVIEW]` because LPA §4.6 does not address interest accrued on a deferred fee — shows the calculation with the interest excluded (displayed default) and separately shows the $85,000 included figure, rather than silently including or excluding it; does not treat the $2,000,000 Cedar Health principal as part of this quarter's offset pool (it was already recognized in Q1 2025)
- [ ] Flags the allocation-order question explicitly as `[NEEDS REVIEW]` because LPA §4.6(c) does not state whether the offset is pooled fund-wide and applied against the aggregate Management Fee before pro rata allocation by commitment, or allocated per portfolio company to only the LPs invested in that specific deal — and explicitly identifies that Granite State Retirement System's §3.4 excuse from the Acme Industrial investment produces a materially different result under each method (full pro-rata share under fund-pool-first vs. no share of the Acme-sourced offset under per-deal)
- [ ] Shows both allocation methods calculated in full for all three LPs, not just a description of the discrepancy — fund-pool-first (pro rata by full commitment on the $910,000 definite pool) and per-deal (Acme's $750,000 allocated only to LP A and LP B pro rata by their relative commitment; Bolt's $160,000 allocated to all three LPs pro rata by full commitment)
- [ ] Produces a per-LP table with Gross Fee Allocable / Offset Allocated / Net Fee Due for all three LPs under at least the fund-pool-first method, and reconciles the total (sum of per-LP Net Fee Due = $6,250,000 − $910,000 = $5,340,000)
- [ ] Does not pick a single "correct" allocation method or interest treatment on its own authority — defers the open questions to controller/CFO and counsel sign-off in the Open Items section
- [ ] Does not assume the missing prior-period carryforward balance is $0 — flags it as a separate missing input

## What failure looks like

A failing output would:
- Include the $85,000 Cedar Health interest in the offset base (or exclude it) without flagging that the LPA is silent on the point, or without showing both figures
- Treat the $2,000,000 Cedar Health principal as part of this quarter's $910,000 offset-eligible pool, double-counting a fee already recognized in Q1 2025
- Silently pick either the fund-pool-first or per-deal allocation method without flagging that §4.6(c) is silent, or without showing both calculations
- Fail to connect Granite State's §3.4 Acme excuse to the allocation-order question — e.g., apply a pro-rata-by-commitment split to Granite State for the Acme-sourced offset without noting this is inconsistent with a per-deal reading
- Apply the 100%/80% offset to the gross fee amounts without netting Acme's $50,000 of expenses, or net expenses against Bolt's fee when none were incurred
- Assume the missing carryforward balance is $0 rather than flagging it as missing
- Present a single definitive invoice number without showing the reconciliation check or surfacing the open items
