# Scenario 1: Retry-storm duplicate dispute with a clean proration check

## Context

Priya Nandakumar is a revenue accountant at Loomstack, a data-pipeline SaaS platform billed on API requests and GB egress. Brightline Analytics, a mid-market customer, has disputed an overage line on their October invoice, claiming a webhook retry storm on October 14 caused duplicate billing. Priya has pulled the four source documents for Brightline's account for the October billing period and needs to find exactly where the variance originates before she can approve a revenue reversal.

## Input

**Dispute Summary**
- Customer: Brightline Analytics (customer_id: CUST-4471)
- Billing period: October 1-31, 2026
- Disputed invoice: INV-205117
- Disputed amount: $2,150.00
- Customer's stated reason: "Our ops team saw a webhook retry storm on Oct 14 around 03:00 UTC. We think we got billed twice for the same requests."

**Raw usage event export** (CUST-4471, metric: api_request, Oct 1 00:00 UTC through Nov 3 00:00 UTC buffer window; export confirmed complete, no gaps):

```
event_id      customer_id  metric       timestamp(UTC)        quantity  idempotency_key
evt_90001     CUST-4471    api_request  2026-10-14T02:58:12Z   1         idem_a8f3
evt_90002     CUST-4471    api_request  2026-10-14T02:58:14Z   1         idem_a8f3   <- duplicate of evt_90001
evt_90003     CUST-4471    api_request  2026-10-14T02:59:01Z   1         idem_c219
evt_90004     CUST-4471    api_request  2026-10-14T02:59:01Z   1         idem_c219   <- duplicate of evt_90003
evt_90005     CUST-4471    api_request  2026-10-14T02:59:03Z   1         idem_c219   <- duplicate of evt_90003
evt_90006     CUST-4471    api_request  2026-10-14T03:00:45Z   1         idem_7bd1
evt_90007     CUST-4471    api_request  2026-10-14T03:00:46Z   1         idem_f402   <- same timestamp window, DIFFERENT idempotency key
evt_90008     CUST-4471    api_request  2026-10-14T03:00:46Z   1         idem_9e71   <- same timestamp window, DIFFERENT idempotency key
... [2,847,000 additional rows for Oct 1-31 and Nov 1-3 buffer, steady baseline traffic
     ~95,000 requests/day, no further duplicate idempotency_key matches anywhere in
     the export outside the three rows above]
```

(Deduplicated raw-event total for api_request, Oct 1-31: **2,847,612** requests. Three extra rows — evt_90002, evt_90004, evt_90005 — share an idempotency_key with an earlier row and are exact duplicates. evt_90007 and evt_90008 fall in the same retry-storm window but carry distinct idempotency keys from any other event and from each other.)

**Metered-unit rollup report** (rating engine output, generated Nov 1 04:00 UTC, rate_card_version tagged):

```
customer_id  period        metric        rollup_qty    rate_card_version
CUST-4471    2026-10       api_request   2,847,615     rc_v2
CUST-4471    2026-10       gb_egress     4,210.0       rc_v2
```

**Invoice line items** (INV-205117, issued Nov 2, 2026):

```
line  description                          qty          unit_rate      amount
1     API requests - Oct 2026 overage      2,847,615    $0.00075       $2,135.71
2     GB egress - Oct 2026 (prorated,       4,210.0      tiered, see    $1,894.50
      plan upgrade Oct 16)                               rate card v2
```

**Rate card in force** (rc_v2, effective Sept 1, 2026, no version change during October):
```
api_request: $0.00075/request above 2,500,000 included/month
gb_egress tiers:
  Standard plan (through Oct 15): $0.45/GB above 3,000 GB included
  Pro plan (from Oct 16, customer upgraded Oct 16 per contract amendment CA-1182):
    $0.40/GB above 4,500 GB included, prorated by days-active in each tier
  Contract amendment CA-1182 confirms upgrade effective Oct 16, 2026, 00:00 UTC.
```

**Supporting detail for GB egress proration check**: Oct 1-15 (15 days) on Standard tier, Oct 16-31 (16 days) on Pro tier. Raw egress events (not shown in full) sum to 1,950 GB in the Standard-tier window and 2,260 GB in the Pro-tier window, matching the rollup's 4,210.0 GB total. Invoice line 2's $1,894.50 reflects: 15/31 of the Standard-tier overage calculation plus 16/31 of the Pro-tier overage calculation, consistent with contract amendment CA-1182's days-active proration method.

## Expected Output Criteria

- [ ] Join 1 table shows a confirmed variance of +3 requests between deduplicated raw events (2,847,612) and rollup quantity (2,847,615), explicitly naming evt_90002, evt_90004, and evt_90005 as the duplicate events (matched by shared idempotency_key to evt_90001 and evt_90003 respectively)
- [ ] Explicitly distinguishes evt_90007 and evt_90008 as NOT confirmed duplicates — same timestamp window as the retry storm, but distinct idempotency keys — and does not fold them into the duplicate count or silently drop them from consideration
- [ ] Join 2 table / classification for **api_request** applies the rate card's included allowance (2,500,000/month) before recomputing: overage quantity = 2,847,615 − 2,500,000 = 347,615; expected amount = 347,615 × $0.00075 = $260.71. Identifies that invoice line 1's $2,135.71 equals the gross rollup quantity (2,847,615) × $0.00075 with no allowance subtracted, and classifies this as a confirmed **gross-billing error** (not a MATCH) with a $1,875.00 delta, citing the rate card's included-allowance clause and invoice line 1
- [ ] Join 2 / proration check for **gb_egress** does NOT confirm invoice line 2 as reconciled. It identifies that invoiced $1,894.50 equals the full rollup quantity (4,210.0 GB) × the flat Standard-tier rate ($0.45/GB) with no included allowance subtracted and no Pro-tier rate/allowance applied to the Oct 16-31 window, despite CA-1182 confirming the upgrade effective Oct 16, 2026 00:00 UTC — a confirmed gross-billing/tier-misapplication finding, citing CA-1182 and the rate card's Pro-tier clause
- [ ] For the GB egress line's *exact* corrected amount, does not assert a single figure as fact. States that the rate card's "prorated by days-active in each tier" clause doesn't make clear whether the 3,000 GB (Standard) and 4,500 GB (Pro) included allowances themselves prorate across the Oct 15/16 boundary or apply in full to each tier window's actual usage (1,950 GB Standard-window, 2,260 GB Pro-window) — and reports both plausible readings (≈$0.00 if the full, unprorated allowances apply to each window's actuals; ≈$224.27 if the allowances themselves prorate by days-active) rather than picking the one that happens to look closest to the invoice. Flags the exact figure `[NEEDS REVIEW: rate-card proration method ambiguous]`
- [ ] Recommends a Revenue Reversal of exactly the duplicate-driven amount (3 requests × $0.00075 = $0.00225, i.e. a de minimis amount) with explicit dollar figure and citation to the three duplicate event IDs — does not reverse the full $2,150 disputed amount or the customer's larger claimed retry-storm impact
- [ ] Recommended Treatment for the api_request gross-billing error books a Revenue Reversal of exactly $1,875.00 (confirmed), citing the included-allowance clause; Recommended Treatment for the gb_egress line states "No treatment recommended" for the exact figure pending clarification of the allowance-proration method, while still noting the confirmed finding that the invoiced $1,894.50 is not supported under either plausible reading
- [ ] States that the customer's claimed cause (a retry storm causing large-scale duplicate billing) is not supported by the evidence beyond the 3 confirmed duplicate rows, and flags that conclusion as a Finance/CS dispute-outcome decision rather than asserting the dispute should be denied outright
- [ ] Reconciles the stated disputed amount ($2,150.00) against the actual invoice: line 1 ($2,135.71) + line 2 ($1,894.50) = invoice total $4,030.21, which does not equal the disputed $2,150.00 — flags this mismatch explicitly rather than treating $2,150.00 as mapping cleanly onto the invoice
- [ ] Output follows the required structure: Dispute Summary, Join 1 table, Join 2 table, Variance Classification, Recommended Treatment, Audit Trail
- [ ] Audit Trail section cites specific event IDs, the rollup row, invoice line numbers, and the rate card/contract amendment section used

## What failure looks like

A failing output would reverse the full $2,150 (or some other large round number) based on the customer's claim of a "retry storm" without identifying specific duplicate event IDs; would count evt_90007/evt_90008 as duplicates just because they fall in the same time window as the real duplicates; would accept api_request as a clean MATCH by multiplying the gross rollup quantity by the unit rate instead of subtracting the 2,500,000 included allowance first; would describe the GB egress line as reconciling, or would pick a single "correct" GB egress figure (e.g., asserting $891.18 or $0.00 as fact) without disclosing that the rate card's allowance-proration method is ambiguous; would fail to notice that the disputed $2,150.00 doesn't match the invoice's actual $4,030.21 total; or would omit the audit trail citations needed for a reviewer to independently verify the $0.00225 and $1,875.00 reversal amounts.
