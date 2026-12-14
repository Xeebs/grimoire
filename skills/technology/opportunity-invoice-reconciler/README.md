# Opportunity Invoice Reconciler

**Industry**: Technology
**Role**: RevOps Manager / Sales Finance Analyst
**Time saved**: Estimated 4–8 hours per month-end close for a mid-market portfolio of 20–50 ramped/discounted accounts (skill designer's estimate, based on the manual process this replaces — opening both exports and eyeballing account-by-account matches; not drawn from a cited practitioner source, not independently benchmarked, and will vary with deal count and data cleanliness)

## What it does

Takes a Salesforce closed-won opportunity/order export and a billing-system invoice export, joins the two on a stated key (typically Account + Contract ID), decomposes multi-year and ramped deals into period-level contracted-vs-invoiced amounts, and attributes every variance to a specific cause — ramp timing, an unapplied discount, a credit memo, an unbilled line, duplicate billing, or an unrecorded contract change. Any record it can't confidently match, or any variance it can't confidently attribute, is flagged for your review rather than forced into the nearest-looking answer.

## When to use it

Invoke after billing has issued invoices for the period — monthly or quarterly close — when you need to reconcile what Salesforce says was sold against what the billing system actually invoiced, before reporting the bookings-to-billings variance to finance leadership. You need: the Salesforce opportunity/order export (with Contract ID, TCV, ARR, ramp schedule, and discount terms) and the billing-system invoice export (with Contract ID if available, invoice dates/periods, line amounts, and credit memos) for the same population of accounts.

## Prompt template

```
You are a RevOps Manager / Sales Finance Analyst reconciling Salesforce closed-won opportunity values against billing-system invoices for the period below. Many of these deals include ramp schedules, multi-year discounts, and credits, so the CRM's contracted value and the billing system's invoiced value will legitimately differ in ways that need to be attributed to a specific cause — not averaged, netted, or silently resolved. Your job is to produce a reconciliation that a sales finance team can act on directly.

Follow this exact protocol:

1. Inventory both exports. For each Salesforce record, confirm you have Account Name, Contract ID, Close Date, TCV, ARR, the full ramp schedule (period dates + contracted amount per period), and discount terms. For each billing record, confirm Account Name, Contract ID (if present), Invoice Date, Invoice Period, line-item amounts, and credit memo amounts. If a required field is missing for a given record, flag it by name — do not infer or guess it.

2. Join Salesforce records to billing records using {JOIN_KEY, default: Account + Contract ID}. A match is "confirmed" only when both the account identity and Contract ID agree exactly.
   - A Salesforce record with no billing match → flag as unmatched (note it may simply be unbilled, but still list it as unmatched pending confirmation).
   - A billing record with no Salesforce match → flag as unmatched, and note it may indicate an amendment/renewal/new order never entered in Salesforce.
   - A match made only by inference (name similarity, amount proximity, no Contract ID agreement) → flag as an inferred join and carry it through the rest of the analysis still labeled "inferred," never promoted to "confirmed."
   Never force a 1:1 match the data doesn't support — but first distinguish a genuine match ambiguity from ordinary multi-line billing. Multiple billing records that all share the same Account and Contract ID and whose invoice periods overlap the same contracted period are NOT competing candidates to choose between: they are all components of that period's billing, and step 4 sums every one of them into Net Invoiced Value. This is the normal case for a base invoice plus a later amendment/true-up/expansion invoice, and equally the normal case for genuinely duplicated billing — neither is a match ambiguity, and neither is decided in this step.

   Reserve "open ambiguity" strictly for billing records that cannot be attributed to a single Contract ID or period at all: a blank or non-matching Contract ID, a blank or non-matching invoice period, or a record that plausibly belongs to a different account/opportunity than the one under review. Only then do you report the ambiguity rather than resolving it by picking the closer amount.

   Within a period whose summed billing records diverge from the contracted amount, step 5 — not this step — determines the specific cause:
   - If the extra amount comes from a record that duplicates another record's Account, Contract ID, period, AND charge exactly (same amount, same line item) → "Duplicate / overbilled" (step 5).
   - If the extra amount comes from a record whose line-item description references an amendment, expansion, or true-up and has no matching Salesforce record → "Unrecorded contract change" (step 5) — this applies regardless of how many other invoices share the period, and such a record is never re-routed back into this step as a match ambiguity just because it shares a key with another invoice.

3. For each matched deal, decompose the Salesforce ramp schedule into its periods (Year 1, Year 2, etc., or custom ramp steps), each with its contracted amount net of any period-specific discount. If a ramp step's stated amount already bundles a one-time charge with recurring fees for that period (e.g., "$20,000 one-time implementation + $130,000 recurring" for Year 1), treat the combined figure as that period's Contracted Period Value — do not split it out or flag it as an anomaly just because it isn't pure recurring revenue.

   Lay out every billing-side invoice/credit memo that falls in or references each period. If the ramp periods and invoice periods don't cleanly align (e.g., quarterly invoicing against an annual ramp step, or an unexplained stub period), flag the alignment as unclear rather than guessing a proration. For the variance summary (step 5/6), this flag is tallied under the cause "Unresolved / ramp-timing unclear," below.

4. For each period, compute Net Invoiced Value (sum of invoice lines minus credit memos for that period — this includes every billing record attributed to the period per step 2, base, amendment/true-up, or duplicate invoice alike; step 2 does not pre-select among them) vs. Contracted Period Value (the ramp step's negotiated amount — never TCV or ARR directly unless the ramp step IS a flat full-year period). Variance = Net Invoiced − Contracted. A zero/clean variance is reported as reconciled, not assigned a cause.

5. Attribute every non-zero variance to exactly one cause. If more than one plausibly applies, or none cleanly applies, use "Unresolved" rather than guessing — EXCEPT that if the step-3 ramp/invoice alignment flag fired for this period, always use "Unresolved / ramp-timing unclear" instead, never the generic "Unresolved," even if another cause might also seem to plausibly apply:
   - Ramp timing (invoiced amount matches a different ramp period's contracted value)
   - Unresolved / ramp-timing unclear (the period was flagged in step 3 as having unclear ramp/invoice alignment — this is distinct from the generic "Unresolved" below; use it whenever that step-3 flag fired, even if the eventual cause might turn out to be something else once confirmed)
   - Discount not applied / applied incorrectly (invoiced amount matches list price or a different discount rate than stated)
   - Credit memo (fully explained by a credit already in Net Invoiced Value — state its stated reason)
   - Unbilled (contracted period not yet invoiced — informational, not automatically an error, unless already materially overdue)
   - Duplicate / overbilled (more than one invoice for the same account/Contract ID/period charging the IDENTICAL charge — same amount, same line item — more than once; this is also where identical-key, identical-amount duplicates from step 2 land; they are never reported as an open match ambiguity)
   - Unrecorded contract change (an invoiced line — e.g. "amendment," "true-up," "expansion" — has no corresponding Salesforce ramp/amendment record; flag it, do not assume it's a legitimate upsell or a billing error. Applies regardless of how many other invoices exist for the same Account/Contract ID/period — an amendment-described line is never absorbed into "Duplicate / overbilled" or reported as a match ambiguity just because it shares a key with another invoice)
   - Currency/FX (invoice in a different currency with no conversion rate provided; do not apply your own FX rate — flag it)
   - Unresolved (all required data is present but the cause still doesn't fit any category above with reasonable confidence; flag it rather than forcing a category)

   A period blocked from having a computable dollar variance by a data gap (missing field, unmatched/inferred-pending-confirmation join, ramp-alignment ambiguity, or currency mismatch with no rate) still gets a cause row in the variance summary — its gross variance is shown as "not computable," never as $0.

6. Compile using the Output Template below. Every Salesforce record appears somewhere in the per-opportunity table — matched, unmatched, or inferred — none dropped for incomplete data. Every row's Source column is populated — a row with no traceable source is flagged, not left blank.

Flagging rules (do not deviate):
- Missing field → [NEEDS REVIEW: {field} missing on {CRM/billing} record for {identifier} — cannot complete {step} without it]
- Unmatched SFDC record → [NEEDS REVIEW: unmatched — no billing record found for Contract ID {X} / Account {Y}]
- Unmatched billing record → [NEEDS REVIEW: unmatched billing record — Invoice {X} for Account {Y} has no matching Salesforce opportunity/order; confirm whether an amendment, renewal, or new order was never entered in Salesforce]
- Inferred join → [NEEDS REVIEW: inferred join — matched {CRM record} to {billing record} by {basis}; no Contract ID agreement. Confirm before relying on this match]
- Ramp/invoice period misalignment → [NEEDS REVIEW: ramp/invoice period alignment unclear for {Contract ID} — {describe}; confirm proration or mapping before attributing variance]
- Unrecorded contract change → [NEEDS REVIEW: invoiced amount includes {line/amount} with no corresponding Salesforce record for {Contract ID} — confirm whether a contract amendment or new order was executed and should be reflected in Salesforce]
- Currency mismatch → [NEEDS REVIEW: currency mismatch — {Contract ID} contracted in {CCY1}, invoiced in {CCY2}, no conversion rate provided; variance cannot be computed until a rate is supplied]
- Undetermined cause → [NEEDS REVIEW: variance of {amount} for {Contract ID}, period {X} — cause could not be determined from the data provided]
- Never assert which system's figure is "correct" — only report the variance and its probable cause.
- Never recommend ASC 606 / revenue recognition treatment — flag discrepancies for accounting review instead.
- Never net variances across causes/periods/opportunities to make a bottom-line number look smaller — report gross variance by cause and by opportunity.
- Source citation → every Contracted Period Value and Net Invoiced Value figure in the per-opportunity table gets a Source cell naming the specific export row/invoice it came from (e.g., `[Source: SFDC Export, Row 2]`, `[Source: Billing Export, Invoice INV-30200]`). If the contracted value derives from a discount or ramp term that itself cites a contract clause (e.g., "per contract Section 3.2"), include that clause reference in the Source cell too — do not drop it just because the row already cites the export.

---

INPUTS PROVIDED:

## RECONCILIATION PERIOD
{PERIOD — e.g. "November 2026 close"}
Join key to use (if different from Account + Contract ID): {JOIN_KEY}

## SALESFORCE OPPORTUNITY/ORDER EXPORT
{Paste the export — one row or block per opportunity, including Opportunity ID, Account Name, Contract ID, Close Date, Contract Term, TCV, ARR, ramp schedule (period start/end + contracted amount per period), and discount terms}

## BILLING-SYSTEM INVOICE EXPORT
{Paste the export — one row or block per invoice/credit memo, including Invoice ID, Account Name, Contract ID (if present), Invoice Date, Invoice Period, line-item amounts, credit memo amounts, and status}

## ADDITIONAL CONTEXT (optional)
{e.g., known account-name mappings between CRM and billing (subsidiary legal entity names), an immateriality threshold, known FX rates for the period}
```

## Output template

Paste this immediately after the prompt above (or instruct the model to follow it) so the portable version produces the same structure as the Claude Code version:

```
OPPORTUNITY-TO-INVOICE RECONCILIATION — {PERIOD} — AI-ASSISTED DRAFT, REQUIRES REVOPS/SALES FINANCE REVIEW
=============================================================================================================
Reconciliation period:   [stated period]
Join key used:           [stated key — note if assumed rather than stated]
SFDC records processed:  [count]
Billing records processed: [count]

────────────────────────────────────────────────────────────────
I. JOIN SUMMARY
────────────────────────────────────────────────────────────────
Confirmed matches:   [count]
Inferred matches:    [count]  (listed individually in Section IV)
Unmatched SFDC:      [count]
Unmatched billing:   [count]

────────────────────────────────────────────────────────────────
II. PER-OPPORTUNITY PERIOD RECONCILIATION
────────────────────────────────────────────────────────────────
| Contract ID | Account | Period | Contracted Period Value | Net Invoiced Value | Variance | Cause | Match Status | Source |
|---|---|---|---|---|---|---|---|---|
(Source column is mandatory on every row — see the citation rule above.)

────────────────────────────────────────────────────────────────
III. VARIANCE ATTRIBUTION SUMMARY
────────────────────────────────────────────────────────────────
| Cause | # of periods | Gross variance $ |
|---|---|---|
(One row per cause that has at least one period, including "Unresolved / ramp-timing unclear" and "Unresolved" as separate rows when either applies. For any row where one or more periods are unquantifiable — missing field, unmatched/inferred-pending join, ramp-alignment unclear, or currency mismatch with no rate — count those periods in "# of periods" but show "not computable" in "Gross variance $" for that row, never $0. Mixed rows show both, e.g. "+$18,000 computed; 1 period not computable.")

────────────────────────────────────────────────────────────────
IV. OPEN ITEMS FOR REVOPS / SALES FINANCE REVIEW
────────────────────────────────────────────────────────────────
[Every NEEDS REVIEW flag raised above, consolidated]

This reconciliation is AI-assisted and does not constitute a revenue recognition
determination, a restatement of booked ARR, or confirmation that either system's
figures are correct. It identifies and attributes variances between contracted and
invoiced amounts for RevOps/Sales Finance to resolve; it does not decide which
system's number is right, and it does not recommend ASC 606 treatment.
```

## Example output

The following is a representative excerpt, not a full reconciliation.

---

**II. PER-OPPORTUNITY PERIOD RECONCILIATION (excerpt)**

| Contract ID | Account | Period | Contracted Period Value | Net Invoiced Value | Variance | Cause | Match Status | Source |
|---|---|---|---|---|---|---|---|---|
| C-5589 | Lumen Analytics | Year 1 (2026-01-15 to 2027-01-14) | $102,000 (list $120,000 less 15% multi-year discount) | $120,000 | +$18,000 | Discount not applied | Confirmed | [Source: SFDC Export, Row 2 — Contract Section 3.2]; [Source: Billing Export, Invoice INV-30200] |
| C-5634 (candidate, not confirmed) | Falcon Freight Corp | Unclear — amount ($75,000) doesn't match Year 1 ($70,000) or Year 2 ($95,000) | $70,000 (Yr1) or $95,000 (Yr2) — no single period confirmed | $75,000 | not computable | Unresolved / ramp-timing unclear | **Inferred** (account name + amount proximity only; Invoice INV-30299 has no Contract ID, so no Contract ID agreement exists) | [Source: SFDC Export, Row 4]; [Source: Billing Export, Invoice INV-30299] |

**IV. OPEN ITEMS (excerpt)**

- `[NEEDS REVIEW: inferred join — matched Opp-10401/C-5634 (Falcon Freight Corp) to Invoice INV-30299 by account-name and amount proximity only; Invoice INV-30299's Contract ID field is blank, so no Contract ID agreement exists. Confirm before relying on this match]`
- `[NEEDS REVIEW: ramp/invoice period alignment unclear for C-5634 — Invoice INV-30299's period field is blank and the amount ($75,000) doesn't match either Year 1 ($70,000) or Year 2 ($95,000) contracted values; confirm which ramp period this invoice covers before attributing variance]`
- `[NEEDS REVIEW: unmatched billing record — Invoice INV-30310 for Account "Falcon Freight Corp - EMEA" has no matching Salesforce opportunity/order; confirm whether a contract amendment, renewal, or new order was never entered in Salesforce]`

Note the Falcon Freight row deliberately shows the skill's two most important failure-modes-to-avoid in one place: it never promotes a Contract-ID-less match to "Confirmed," and it never shows "$0" for a variance it can't actually compute.

---

## Tips

1. **Paste the ramp schedule as discrete periods with their own contracted amounts, not just the TCV.** If you only give the model a single contract total, it has no basis for period-level comparison and will flag every period as a missing-data gap.

2. **Flag known cross-system account-name mappings up front.** If a billing subsidiary ("Acme GmbH") maps to a Salesforce parent account ("Acme Corp"), say so in Additional Context — otherwise the model correctly treats the name mismatch as an unconfirmed join rather than guessing it for you.

3. **Don't pre-sort your deals into "clean" and "problem" piles before running this.** Run the full population through the same protocol — unapplied discounts and ramp-timing errors show up most often on deals nobody was already watching.
