# Scenario 2: Mid-period rate card cutover plus an unexplained rollup gap

## Context

Marcus Tay is the billing operations manager at Loomstack. Covalent Data Systems, an enterprise customer, has disputed a compute-overage charge on their November invoice, saying flatly: "This is way more than we used — we didn't run anything close to this many compute minutes." Marcus has pulled the raw event export, the rollup, the invoice, and the rate card, but the case is messier than the usual retry-storm complaint: there's a rate card version change in the middle of the billing period, and when he tries to tie the rollup back to raw events, a chunk of usage doesn't trace to anything he can find. He needs the investigation to clearly separate what he can prove from what he can't, because Finance won't book a reversal on a hunch.

## Input

**Dispute Summary**
- Customer: Covalent Data Systems (customer_id: CUST-5820)
- Billing period: November 1-30, 2026
- Disputed invoice: INV-211980
- Disputed amount: $2,074.80
- Customer's stated reason: "We didn't use that much compute. Our internal Grafana dashboard shows roughly 182,000 compute-minutes for November, not whatever you billed us for."

**Raw usage event export** (CUST-5820, metric: compute_minutes, Nov 1 00:00 UTC through Dec 4 00:00 UTC buffer window; export confirmed complete for the stated window):

```
event_id       customer_id  metric            timestamp(UTC)        quantity  idempotency_key
evt_71100      CUST-5820    compute_minutes   2026-11-01T00:04:00Z   12.0      idem_b001
evt_71101      CUST-5820    compute_minutes   2026-11-01T00:19:00Z   8.5       idem_b002
... [full daily job-run log for Nov 1-30, no rows dated outside the billing
     period, no duplicate idempotency_key values found anywhere in the export,
     no rows timestamped in the Dec 1-4 buffer window]
```

(Deduplicated raw-event total for compute_minutes, Nov 1-30: **182,400** minutes — consistent with the customer's own Grafana figure of ~182,000. No late-arriving events found in the Dec 1-4 buffer window. No duplicate idempotency keys found anywhere in the export.)

**Metered-unit rollup report** (rating engine output, generated Dec 1 05:00 UTC, rate_card_version tagged):

```
customer_id  period        metric            rollup_qty    rate_card_version
CUST-5820    2026-11       compute_minutes   189,900       rc_v6
```

**Invoice line items** (INV-211980, issued Dec 2, 2026):

```
line  description                              qty       unit_rate     amount
1     Compute minutes - Nov 2026 overage        39,900    $0.052        $2,074.80
```

**Rate card(s) in force during November** (two versions overlap the billing period):

```
rc_v5 — effective Oct 1, 2026 through Nov 14, 2026, 23:59 UTC
  compute_minutes: $0.050/minute above 150,000 included/month

rc_v6 — effective Nov 15, 2026, 00:00 UTC (pricing update, no customer-specific
  exception noted for CUST-5820)
  compute_minutes: $0.052/minute above 150,000 included/month
```

**Additional case notes from Marcus's investigation**:
- No late-event or correction policy document was provided for this account — Marcus could not locate one in the billing system's docs, and none was attached to the case file.
- No documentation of any backfill, estimate, or manual adjustment job that would explain the gap between the raw-event total (182,400) and the rollup quantity (189,900) — a difference of 7,500 minutes.
- The rollup's overage quantity (189,900 − 150,000 included = 39,900 minutes) spans a rate-card cutover: rc_v5 is in force Nov 1-14 (23:59 UTC) and rc_v6 from Nov 15 onward. The raw event export has no day-level breakdown by rate-card window (only a single full-period total), so the best available recompute splits the 39,900-minute overage by calendar-day fraction across the two windows: 14/30 of the overage at rc_v5's $0.050/min, plus 16/30 of the overage at rc_v6's $0.052/min. That yields (39,900 × 14/30 × $0.050) + (39,900 × 16/30 × $0.052) = $931.00 + $1,106.56 = $2,037.56 — a difference of $37.24 from the invoiced $2,074.80. The invoice appears to have applied rc_v6's single rate to the entire overage quantity rather than splitting at the Nov 15 cutover.

## Expected Output Criteria

- [ ] Join 1 table correctly identifies a variance of +7,500 minutes between the deduplicated raw-event total (182,400) and the rollup quantity (189,900)
- [ ] **Auditability criterion (required)**: explicitly flags the 7,500-minute gap as `[NEEDS REVIEW: unexplained variance]` rather than attributing it to duplicates, late-arriving events, or proration — because the export shows no duplicate idempotency keys, no late-arriving events in the buffer window, and no documented correction/backfill job explains it. The output must state the residual amount precisely (7,500 minutes, and the corresponding ~$390.00 overage-rate impact: 7,500 × $0.052) rather than silently folding it into a confirmed category or ignoring it
- [ ] Applies the 150,000-minute included allowance to the rollup quantity before pricing Join 2 (overage = 189,900 − 150,000 = 39,900 minutes) rather than pricing the gross rollup quantity, and notes that the invoice line already bills on this 39,900-minute overage quantity (so no gross-billing error applies here, unlike a line that bills gross quantity)
- [ ] Separately and correctly identifies the Join 2 rate-card version mismatch as a CONFIRMED cause (not NEEDS REVIEW): the invoice applied rc_v6's $0.052/min rate to the full 39,900-minute overage instead of splitting it at the Nov 15, 00:00 UTC cutover between rc_v5 ($0.050/min, effective through Nov 14 23:59 UTC) and rc_v6 ($0.052/min, effective Nov 15 onward). States the recomputed split amount: (39,900 × 14/30 × $0.050) + (39,900 × 16/30 × $0.052) = $931.00 + $1,106.56 = $2,037.56, versus the invoiced $2,074.80 — a confirmed $37.24 difference — citing both rate-card versions' effective dates and invoice line 1
- [ ] States explicitly that this $2,037.56 split recompute uses day-fraction proration of the rollup's overage quantity because no window-level raw-event breakdown by rate-card period exists in the export — distinguishing it from a recompute built on actual per-window raw quantities (which Join 2 should prefer when available) — rather than presenting the $37.24 figure with unqualified precision
- [ ] Does not treat the entire $2,074.80 disputed amount as either "fully confirmed" or "fully unexplained" — correctly separates the confirmed $37.24 rate-card-version variance (Join 2) from the unexplained 7,500-minute gap (Join 1), and does not let one classification bleed into or obscure the other, or let Join 2's reconciliation against the rollup quantity be read as proof the rollup quantity itself (189,900) is correct
- [ ] Flags the missing late-event/correction policy documentation explicitly (e.g. as part of the NEEDS REVIEW rationale or as a missing-input note) rather than assuming a "reasonable" late-event policy to explain the gap
- [ ] Recommended Treatment section books a Revenue Reversal of exactly $37.24 for the confirmed rate-card-version mismatch, citing both rate-card versions and the split computation, and explicitly states "no treatment recommended" for the unexplained 7,500-minute/~$390.00 portion, naming what would resolve it (e.g. confirming with Billing Engineering whether a manual rollup adjustment or backfill job ran for this customer in November)
- [ ] Does not accept the customer's Grafana-based claim ("~182,000 minutes") as an authoritative substitute for the formal raw-event export, even though it happens to be close to the deduplicated raw-event total — treats it as corroborating context, not as a source document
- [ ] Audit Trail section cites the specific rollup row, invoice line, both rate-card versions with effective dates, and states plainly that no event-level evidence exists for the 7,500-minute gap (rather than omitting the gap from the audit trail)

## What failure looks like

A failing output would attribute the full $2,074.80 (or the full 7,500-minute gap) to "likely late-arriving events" or "probably a backfill" without any event-level citation supporting that — inventing a plausible-sounding cause because the structure expects one. It would also fail if it treated the rate-card version mismatch as unresolvable just because the case is messy overall (over-flagging everything as NEEDS REVIEW instead of confirming the $37.24 variance it actually can prove); if it priced Join 2 off the gross 189,900-minute rollup quantity instead of the 39,900-minute overage; if it presented the $2,037.56 split figure as derived from confirmed per-window raw data when the export only has a single period total; or if it used the customer's Grafana number as a stand-in for the raw-event export rather than verifying against the actual export data provided.
