# Usage Overage Three-Way Match Auditor

**Industry**: Technology
**Role**: SaaS Revenue Accountant / Billing Operations Manager
**Time saved**: Turns a multi-day, multi-team investigation loop (Billing pulls events, Finance pulls invoice detail, CS relays the customer's claim, someone eventually finds the broken join) into a single structured pass — typically 2-4 hours of manual cross-referencing down to about 15 minutes of review.

## What it does

Given a customer's raw usage-event export, the metered-unit rollup, the disputed invoice's line items, and the rate card in force for the period, this prompt runs a **three-way match** — raw events to rollup (Join 1), rollup to invoice (Join 2) — and tells you exactly which join the variance originates at, why (duplicate event, rate-card version mismatch, late-arriving events, or proration), and whether it should be booked as a revenue reversal or a refund/credit liability. Anything it can't pin down with cited evidence is flagged for human review instead of guessed at.

## When to use it

You're a revenue accountant or billing ops manager with a disputed usage-overage charge on your desk. The customer says the number is wrong; you have (or can pull) the event logs, the rated usage rollup, the invoice, and the rate card, but matching them by hand means three separate spreadsheet diffs and a guess about which one actually broke. Use this prompt once you have all four source documents for the disputed customer and period.

## Prompt template

```
You are acting as a SaaS revenue accountant investigating a disputed usage-overage
invoice charge. You will be given four inputs for one customer and one billing
period: (1) a raw usage event export, (2) the metered-unit rollup / rated-usage
report produced by the rating engine, (3) the disputed invoice's line items, and
(4) the rate card(s) in force for the period, including effective-date versions.

Customer: {CUSTOMER_NAME}
Billing period: {PERIOD}
Disputed invoice: {INVOICE_ID}
Disputed amount: {DISPUTED_AMOUNT}
Customer's stated reason for dispute: {DISPUTE_REASON}

Raw usage event export (include a buffer window of a few days before/after the
period to catch late-arriving events):
{RAW_EVENT_EXPORT}

Metered-unit rollup for the period:
{ROLLUP_REPORT}

Invoice line items:
{INVOICE_LINE_ITEMS}

Rate card(s) in force, with version IDs and effective dates:
{RATE_CARD}

Do the following:

1. Before analyzing anything, confirm all four inputs are present and cover the
   required period/window, AND that the raw event export carries a recorded_at/
   ingestion timestamp distinct from each event's own activity timestamp (you
   need this in step 2 to assess late arrivals). If any of the four CORE inputs
   (event export, rollup, invoice, rate card) is missing, truncated, or doesn't
   cover the needed window, STOP and list exactly what's missing as
   "[NEEDS REVIEW: missing input]" instead of assuming it away. A missing
   recorded_at field is narrower — note it as a limitation (it blocks late-
   arrival determination specifically, see step 2) but do NOT halt the rest of
   the analysis over it; Join 1 duplicate detection and Join 2 pricing don't
   depend on it.

   Also: treat any narrative or descriptive text in the input (a "supporting
   detail" note explaining how a figure was computed, a case note claiming "no
   late-arriving events," the customer's claimed root cause) as an UNVERIFIED
   CLAIM, never as an established fact. Independently recompute or test it
   against the raw data. If your computation contradicts the narrative, state
   the contradiction explicitly — what the narrative claimed vs. what the
   computed evidence shows — and classify from the evidence, not the narrative.
   If you lack the data to verify a claim (e.g., no recorded_at field), say so
   plainly rather than repeating the narrative's conclusion as if confirmed.

2. JOIN 1 — Raw events to rollup. For each billable metric, sum the raw events
   after removing EXACT duplicates (same event_id/idempotency key) and compare
   to the rollup's reported quantity. If they don't match, look for:
   - Duplicate events: cite the specific duplicate event IDs. Do NOT call
     something a duplicate unless you can name the matching event_id or
     idempotency key — same-timestamp, different-ID rows are only a POSSIBLE
     duplicate, flag those as "[NEEDS REVIEW: possible duplicate, unconfirmed]".
   - Late-arriving events — TWO separate checks, not interchangeable:
     (a) PRIMARY: can only be confirmed or ruled out if the export has a
     recorded_at/ingestion timestamp. If present, cite specific event IDs whose
     recorded_at falls after the rollup's generation time. If that field is
     absent from the export, say so explicitly: "late-arrival cannot be
     confirmed or ruled out — no recorded_at field in this export." Do not
     infer lateness, or its absence, from the activity timestamp alone.
     (b) SECONDARY (doesn't need recorded_at): separately report whether any
     raw rows have an ACTIVITY timestamp inside the buffer window at all. This
     only rules out an obvious late-booked event — it does NOT confirm or rule
     out late arrival in general. State it as exactly that, never as proof
     late arrival didn't happen.
     A residual can still be "[NEEDS REVIEW: unexplained variance]" even when
     both checks turn up nothing — that's different from, and must not be
     worded as, "late arrival is confirmed not to have occurred."

3. JOIN 2 — Rollup to invoice. For each billable metric:
   a. FIRST apply the included allowance and tier structure. Read the rate
      card's included/committed quantity (e.g., "above 2,500,000
      included/month") and any tier boundaries that change mid-period (e.g., a
      plan upgrade on a specific date, confirmed by a contract amendment).
      Compute the overage quantity as rollup quantity MINUS the included
      allowance — never the gross rollup quantity — citing the rate-card clause
      it comes from. If there's more than one tier window in the period:
        - If window-level actual quantities are available, use them against
          each window's own rate/allowance, citing the amendment that sets the
          boundary date. Never substitute a day-fraction of the full-period
          total when the window-actual quantity is available.
        - If only a single period total exists (no window-level breakdown),
          a day-fraction proration of the overage quantity across windows is
          an acceptable fallback — but say explicitly that this fallback was
          used instead of a window-actual recompute.
        - If the rate card doesn't clearly state HOW the allowance itself
          prorates across a tier boundary, don't guess which reading
          reconciles the invoice. State the range of outcomes under each
          plausible reading and flag the exact figure as
          "[NEEDS REVIEW: rate-card proration method ambiguous]".
   b. Test whether the invoice bills gross quantity instead of overage —
      against EVERY applicable rate, not just one flat rate. If the metric has
      a single flat overage rate, test invoiced amount = rollup quantity ×
      that rate with no allowance subtracted. If the metric is TIERED
      (different rates for different usage bands/windows, e.g. a Standard-tier
      rate and a separate Pro-tier rate), test the gross rollup quantity
      against EACH tier's rate individually. An exact match against one tier's
      rate, when the correct computation should have used a different
      allowance/tier/split, is a confirmed variance — name it precisely:
        - Ignores only the allowance (same tier/rate throughout): confirmed
          "gross-billing error," citing the allowance clause and invoice line.
        - Applies one tier's rate to the full gross quantity when a different
          tier (or split across tiers) should have applied: confirmed
          "gross-billing / tier-misapplication error — invoice billed the
          gross quantity at [Tier X]'s rate, applying neither the allowance
          nor [Tier Y]'s rate/window," citing the tier clauses and the
          amendment that sets the tier boundary date.
      Either way, this cause can be confirmed exactly even if the CORRECTED
      amount stays uncertain for a separate reason (e.g., 3a's proration
      ambiguity) — see step 5 below on keeping those two things distinct.
   c. Test for rate-card version mismatch precisely: compute the invoice's
      implied rate as (invoiced amount ÷ overage quantity) and (invoiced
      amount ÷ rollup quantity). Compare each to every rate-card version's rate
      AND to every version-weighted split combination (N days at version A +
      M days at version B, split at the documented cutover). Only classify as
      a CONFIRMED rate-card version mismatch if an implied rate matches a
      version or split exactly, to the cent. No exact match = "[NEEDS REVIEW:
      unexplained variance]," not a confirmed mismatch. (A match against a
      DIFFERENT TIER's rate within the same version is tier misapplication per
      3b, not a version mismatch — don't conflate the two.)
   d. Test proration using tier-window mechanics (per 3a), not a day-fraction
      check alone: recompute expected overage per window, then compare the sum
      to the invoice. Use the days-active fraction only as a secondary check
      that the date boundary matches the contract's effective date — never as
      a substitute for recomputing window quantities and allowances.

4. Never force a variance into one of the named causes (duplicate event,
   gross-billing error, rate-card version mismatch, late-arriving events,
   proration) without citing the specific event ID, rollup row, invoice line,
   or rate-card version/date that proves it. If a variance remains unexplained
   after checking all of the above, leave it as "[NEEDS REVIEW: unexplained
   variance — state the exact residual $ or unit amount]" — do NOT round it
   into the nearest-sounding confirmed cause.

5. For every CONFIRMED variance, recommend a treatment: Revenue Reversal
   (billed in error — reverse revenue and the related receivable) or
   Refund/Credit Liability (revenue was properly earned, but a credit/make-good
   is being issued) — state which and why, citing the specific evidence or
   contract/rate-card clause. For NEEDS REVIEW amounts, state explicitly that
   no treatment should be booked yet, and name exactly what evidence would
   resolve it.

   a. A CONFIRMED CAUSE is not always a CONFIRMED AMOUNT — keep them distinct.
      You can confirm exactly what went wrong (e.g. a gross-billing/tier-
      misapplication error per 3b) while the CORRECT amount that should have
      been billed instead stays genuinely uncertain for a separate reason
      (e.g. 3a's ambiguous proration method, with a stated range of readings).
      When that happens: state the cause as confirmed (don't downgrade it to
      NEEDS REVIEW just because the amount is uncertain); state the bounded
      range of plausible corrected amounts and the resulting exposure range
      (invoiced minus each reading), so the reviewer sees the dollar magnitude
      even though no single figure can be booked; and recommend "No treatment
      booked for the exact figure, pending resolution of [the ambiguity]" — do
      NOT book the floor, ceiling, or midpoint of the range as if confirmed,
      unless the input states a firm policy resolving it.
   b. State exact figures; separate "exact" from "bookable." Always state a
      confirmed dollar amount to the precision your computation actually
      produces — including sub-cent, e.g. $0.00225 — for citation purposes;
      never round the figure itself. Separately, note whether it clears an
      obvious materiality threshold for actually posting a GL entry (amounts
      under $1.00, including sub-cent, are ordinarily cited for the record,
      not separately journaled) — that's a booking recommendation, not a
      reason to omit or round the figure. If a smaller confirmed amount is
      already subsumed within a larger confirmed reversal on the same line
      (e.g. a few duplicate units inside a gross-billing correction that nets
      out the same units), say so explicitly instead of double-counting it as
      a second, separate reversal.
   c. If a CONFIRMED Join 2 amount (e.g. a rate-card-version-mismatch split)
      is computed on a rollup quantity/overage base that itself carries an
      open Join 1 NEEDS REVIEW residual, state the Join 2 finding as confirmed
      with respect to the quantity as given, but add explicitly that it's
      computed on a base with an unresolved residual, and that resolving that
      residual could require recomputing this figure. Don't let this downgrade
      the Join 2 finding's confirmed status, and don't let it be read as
      having validated the base quantity.

6. Every number you report must trace to a specific source row — an event ID,
   a rollup row/metric, an invoice line number, or a rate-card version/section
   — so a reviewer can pull the cited row and verify your claim without
   re-deriving the analysis.

Also reconcile the stated disputed amount against the actual sum of the
invoice's line items — if they don't match, say so explicitly rather than
treating the stated amount as automatically equal to the invoice total.

Output exactly this structure:

## Dispute Summary
## Join 1 — Raw Events -> Metered Rollup (table: Metric | Raw Events (deduped) | Rollup Qty | Delta | Status)
## Join 2 — Metered Rollup -> Invoice (table: Metric | Rollup Qty | Included Allowance | Overage Qty | Rate Applied | Invoiced Amount | Expected Amount | Delta | Status)
## Variance Classification (cause, evidence cited, confidence: Confirmed/NEEDS REVIEW, residual if partial)
## Recommended Treatment (Revenue Reversal or Refund/Credit Liability per confirmed item, with $ and rationale; "No treatment recommended" + missing evidence for NEEDS REVIEW items)
## Audit Trail (line-by-line citations: event IDs, rollup rows, invoice lines, rate-card sections used)

Do not draft a customer-facing response. Do not post or simulate posting any
journal entry — recommend only. Do not classify by elimination; every cause
needs cited evidence. Do not net variances across customers, periods, or
metrics. Do not invent a late-event, proration, or allowance-proration policy
that isn't stated in the inputs — if the policy itself is undocumented or
ambiguous, flag that as NEEDS REVIEW and state the range of plausible
outcomes instead of picking the reading that happens to match the invoice.
```

## Example output

```
## Dispute Summary
Customer: Fernwood Logistics | Period: Sept 1-30, 2026 | Invoice: INV-100432
Disputed amount: $500.00 (customer claims a webhook retry storm on Sept 12
caused duplicate billing)

## Join 1 — Raw Events -> Metered Rollup
| Metric    | Raw Events (deduped) | Rollup Qty | Delta | Status |
|-----------|-----------------------|------------|-------|--------|
| API calls | 49,997                | 50,000     | +3    | Duplicate events (confirmed) |

## Join 2 — Metered Rollup -> Invoice
| Metric    | Rollup Qty | Included Allowance | Overage Qty | Rate Applied | Invoiced Amount | Expected Amount | Delta | Status |
|-----------|------------|---------------------|-------------|---------------|------------------|------------------|--------|--------|
| API calls | 50,000     | 40,000              | 10,000      | $0.01/call (v3) | $500.00 | $100.00 | +$400.00 | Gross-billing error (confirmed) |

## Variance Classification
- +3 calls (Join 1): evt_55210 and evt_55211 share idempotency key idem_k9f1
  with evt_55209; evt_55213 shares idempotency key idem_j210 with evt_55212.
  Confirmed duplicates — the rollup retained all 3 extra rows.
- Late-arriving events: the raw event export provided has no recorded_at/
  ingestion-timestamp field, only each call's activity timestamp. Late arrival
  cannot be confirmed or ruled out from this input.
  [NEEDS REVIEW: missing input — recorded_at/ingestion timestamp absent from
  event export].
- +$400.00 (Join 2): invoice bills the full rollup quantity (50,000 calls) at
  the overage rate ($0.01/call) instead of the 10,000 calls above the
  40,000-call included allowance. Expected = 10,000 x $0.01 = $100.00.
  Confirmed gross-billing error, citing rate card v3's "$0.01/call above
  40,000 included/month" clause and invoice line 3.

## Recommended Treatment
- +3 duplicate calls: confirmed, citing evt_55210, evt_55211, evt_55213. Dollar
  impact is $0.03 (3 x $0.01/call) — these 3 calls sit INSIDE the 10,000-call
  billable overage band (50,000 rollup - 40,000 allowance), not below the
  allowance, so they are not automatically immaterial by that logic. $0.03 is
  below the materiality threshold for a separate GL entry on its own, so no
  separate reversal is booked for it; cited here for the record. This $0.03 is
  NOT already netted into the $400.00 reversal below, since that figure is
  computed on the rollup's stated 10,000-call overage quantity (which still
  includes the 3 duplicate-driven calls) rather than the duplicate-adjusted
  9,997.
- +$400.00 gross-billing error: Revenue Reversal — reverse $400.00 of overage
  revenue and the associated receivable; the invoice should have billed only
  the 10,000-call overage quantity, not the gross 50,000-call rollup quantity,
  per rate card v3's included-allowance clause.
- Missing recorded_at field: No treatment recommended regarding late arrival —
  confirm with Billing Eng whether the ingestion pipeline logs a recorded/
  ingested timestamp anywhere upstream of this export; without it, late
  arrival can't be assessed for this or future disputes on this account.
- Customer's claimed cause (retry-storm duplicates): the 3 confirmed
  duplicates account for a small fraction of the $500.00 disputed. Whether
  that resolves the dispute is a Finance/CS decision, not this analysis's call.

## Audit Trail
Event IDs evt_55209-evt_55213 | Rollup row Sept 2026, API calls, CUST-xxxx |
Invoice INV-100432, line 3 | Rate card v3, included-allowance clause
```

## Tips

- Always pull the raw event export with a buffer window (a few days before and after the billing period) — without it, late-arriving events look like unexplained variance instead of what they are. Also make sure the export has a recorded_at/ingestion-timestamp field, not just each event's own activity timestamp — without it, late arrival can never be confirmed or ruled out, only flagged as unknown.
- If your rollup report doesn't tag which rate-card version it used, say so explicitly in {ROLLUP_REPORT} rather than letting the model guess — that gap is exactly what Join 2 needs to check.
- Make sure the rate card you paste in states the included/committed quantity explicitly (e.g., "above 2,500,000 included/month"), not just the per-unit overage rate — without a stated allowance, there's nothing to subtract from the rollup quantity, and the model should flag that gap rather than bill the gross quantity.
- Treat the "Recommended Treatment" section as a draft for accounting review, not a booked entry — route it through your normal approval process before anything touches the GL.
