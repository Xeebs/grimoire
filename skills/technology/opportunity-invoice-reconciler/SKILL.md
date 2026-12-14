---
name: opportunity-invoice-reconciler
description: Given a Salesforce closed-won opportunity/order export and a billing-system invoice export, joins records on a stated key, decomposes ramped and multi-year discounted deals into period-level contracted-vs-invoiced amounts, attributes every variance to a specific cause (ramp timing, discount not applied, credit memo, unbilled line, duplicate billing, or unresolved), and flags unmatched records, inferred joins, and metric-definition ambiguity — for RevOps Managers and Sales Finance Analysts reconciling monthly bookings-to-billings.
industry: technology
role: RevOps Manager / Sales Finance Analyst
trigger: At month-end or quarter-end close, after billing has issued invoices for the period, when RevOps or Sales Finance must reconcile Salesforce closed-won contract values against billing-system invoices — especially for deals with ramp schedules, multi-year discounts, or credits — before the bookings-to-billings variance is reported to finance leadership.
---

## Context

In most SaaS and subscription businesses, Salesforce (or another CRM) is the system of record for what was *sold* — opportunity/order records carry Total Contract Value (TCV), Annual Recurring Revenue (ARR), ramp schedules, and discount terms as negotiated. A separate billing system (Zuora, Chargebee, NetSuite, Stripe Billing, or similar) is the system of record for what was *invoiced* — actual invoice lines, credit memos, and payment status. These two systems routinely diverge:

- A multi-year deal rolls into its Year 2 ramp step, but billing re-invoices Year 1's amount because the ramp schedule wasn't updated in the billing platform.
- A negotiated multi-year discount is recorded on the Salesforce opportunity but never configured on the billing-system subscription, so the customer is invoiced at list price.
- A credit memo issued for an SLA breach or service credit reduces the net invoiced amount, but the CRM opportunity still shows the full contracted value.
- A contract amendment or upsell is processed directly in the billing system (or via a manual invoice) without a corresponding Salesforce order/amendment record, so billing shows revenue the CRM has no record of — or vice versa.

Vendor commentary (Outreach, Definite, Lago, and similar RevOps blogs) describes this gap clearly but does not provide a repeatable reconciliation procedure. Today, the RevOps manager or sales finance analyst manually opens both exports, eyeballs amounts account by account, and acts as the human join between two systems that use different field names and sometimes different metric definitions (booked TCV vs. ARR vs. invoiced amount) for what should be the same number. This skill is that procedure, run on exports the practitioner already has on their screen — it does not connect to Salesforce or the billing system itself.

## Required inputs

1. **Salesforce opportunity/order export** — at minimum: Opportunity ID, Account Name, Contract ID (or Order ID), Close Date, Contract Term, Total Contract Value (TCV), ARR, the ramp schedule (each period's start/end date and contracted amount), and discount terms (if any).
2. **Billing-system invoice/subscription export** — at minimum: Invoice ID, Account Name, Contract ID (or Order ID, if the billing system carries it), Invoice Date, Invoice Period covered, line-item amounts, any credit memo amounts, and invoice status.
3. **Stated join key** — the practitioner must state which field(s) link a Salesforce record to a billing record (typically Account + Contract ID). If this isn't stated, assume Account + Contract ID and say so explicitly in the output header.

If either export is missing required columns for a given record, do not substitute a plausible value — flag it per Step 1 below.

## Instructions

Work through every opportunity/order in the Salesforce export, in the order given. Do not pre-filter to "problem" deals — a deal that looks routine is exactly where an unapplied discount or an unflagged ramp-timing issue hides.

### Step 1 — Inventory and confirm the join key

For each Salesforce record, confirm you have: Account Name, Contract ID, Close Date, TCV, ARR, the full ramp schedule (if any), and discount terms. For each billing record, confirm you have: Account Name, Contract ID (if present), Invoice Date, Invoice Period, line-item amount(s), and credit memo amount (if any).

If a required field is missing on either side for a given record, flag it: `[NEEDS REVIEW: {field} missing on {CRM/billing} record for {identifier} — cannot complete {step} without it]`. Do not infer a Contract ID, account mapping, or period from surrounding context.

### Step 2 — Join Salesforce records to billing records

Join using the stated key (Account + Contract ID by default). A record pair is a **confirmed match** only when both the account identity and Contract ID agree exactly (allowing for stated legal-entity-name variants only if the practitioner's input explicitly maps them — never assume a subsidiary name is the same account on your own judgment).

- If a Salesforce record has no corresponding billing record at all, mark it `[NEEDS REVIEW: unmatched — no billing record found for Contract ID {X} / Account {Y}]`. It may simply be unbilled (see Step 5) — state that possibility, but still list it as unmatched pending confirmation.
- If a billing record has no corresponding Salesforce record, mark it `[NEEDS REVIEW: unmatched billing record — Invoice {X} for Account {Y} has no matching Salesforce opportunity/order; confirm whether a contract amendment, renewal, or new order was never entered in Salesforce]`.
- If a match can only be made by inference — matching on account name and amount proximity because Contract ID is missing or blank on one side, or because the account name differs between systems (subsidiary name, abbreviation, legal entity suffix) — do not treat it as confirmed. Mark it `[NEEDS REVIEW: inferred join — matched {CRM record} to {billing record} by {basis for the inference}; no Contract ID agreement. Confirm before relying on this match]`, and carry it through the remaining steps labeled as inferred rather than confirmed.

Never force a 1:1 match when the evidence doesn't support one — but first distinguish a genuine match ambiguity from ordinary multi-line billing. Multiple billing records that all share the same Account and Contract ID and whose invoice periods overlap the same contracted period are **not** competing candidates to choose between: they are all components of that period's billing, and Step 4 sums every one of them into that period's Net Invoiced Value. This is the normal case for a base invoice plus a later amendment, true-up, or expansion invoice, and equally the normal case for genuinely duplicated billing — neither is a match ambiguity, and neither is decided in this step.

Reserve "open ambiguity" strictly for billing records that cannot be attributed to a single Contract ID or period at all: a blank or non-matching Contract ID, a blank or non-matching invoice period, or a record that plausibly belongs to a different account/opportunity than the one under review (see the Step 1 and Step 3 flags). Only in that situation do you report the ambiguity rather than resolving it by picking the closer amount.

Within a period whose summed billing records exceed (or otherwise diverge from) the contracted amount, Step 5 — not this step — determines which specific cause explains the gap:
- If the excess comes from a billing record that duplicates another record's Account, Contract ID, period, and charge exactly (same amount, same line item), it is classified under Step 5 "Duplicate / overbilled."
- If the excess comes from a billing record whose line-item description references an amendment, expansion, or true-up and has no matching Salesforce ramp or amendment record, it is classified under Step 5 "Unrecorded contract change" — this applies regardless of how many other invoices share the same period, and such a record is never re-routed back into this step as a match ambiguity just because it shares a key with another invoice.

### Step 3 — Decompose each matched deal into its periods

For every confirmed or inferred match, lay out the Salesforce ramp schedule as a sequence of periods (e.g., Year 1, Year 2, Year 3, or custom ramp steps), each with its contracted amount and its discount terms if the discount varies by period (e.g., a promotional discount that expires after Year 2). Then lay out every billing-side invoice and credit memo that falls within or references each period.

State explicitly, for each period, which CRM metric you are comparing: the **contracted period value** (the ramp step's negotiated amount, net of any discount stated for that period) — not TCV and not ARR, unless the ramp step itself is a full-year period at a flat ARR. If a ramp step's stated contracted amount already bundles a one-time charge with recurring fees for that period (e.g., a Year 1 amount stated as "$20,000 one-time implementation + $130,000 recurring"), treat the combined, bundled figure as that period's Contracted Period Value — do not split the one-time fee out into its own line or flag it as an anomaly solely because it isn't a pure recurring amount; the ramp schedule already tells you it belongs to that period.

If the ramp schedule doesn't cleanly map to the invoice periods given (e.g., billing invoices quarterly against an annual ramp step, or a stub/partial period exists at contract start with no stated proration rule), do not assume how to split it — flag it: `[NEEDS REVIEW: ramp/invoice period alignment unclear for {Contract ID} — {describe the mismatch}; confirm proration or mapping before attributing variance]`. For Section III purposes, this flag is tallied under the cause "Unresolved / ramp-timing unclear" (see Step 5) — it is never left out of the variance attribution summary just because no number could be computed.

### Step 4 — Compute the period-level variance

For each period, compute: **Net Invoiced Value** = sum of invoice line items for that period, minus any credit memos applied to that period. This sum includes every billing record attributed to the period per Step 2 — base invoice, amendment/true-up invoice, or duplicate invoice alike; Step 2 does not pre-select among them. Compare it to the **Contracted Period Value** from Step 3.

- Variance = Net Invoiced Value − Contracted Period Value (state the sign; a negative variance means underbilled relative to contract, positive means overbilled).
- If variance is zero (or within a practitioner-stated immaterial threshold, if one was given — otherwise treat any non-zero variance as reportable, however small), state the period reconciles cleanly. Do not manufacture a cause for a clean period.

### Step 5 — Attribute the cause of every non-zero variance

Classify each variance into exactly one of the following causes. If more than one plausibly applies, or none cleanly applies, use the last option ("Unresolved") rather than guessing — **except** that if the Step 3 ramp/invoice period alignment flag fired for this period, always classify it as "Unresolved / ramp-timing unclear," never the generic "Unresolved" catch-all, even if some other cause might also seem to plausibly apply:

- **Ramp timing** — the invoiced amount matches a *different* ramp period's contracted value than the one the invoice date/period falls into (e.g., Year 1's amount was invoiced at the Year 2 anniversary).
- **Unresolved / ramp-timing unclear** — the period was flagged in Step 3 as `[NEEDS REVIEW: ramp/invoice period alignment unclear ...]` because the ramp schedule and the billing period(s)/amount don't cleanly map and no proration rule was given. This is distinct from the generic "Unresolved" cause below: use this category whenever the Step 3 ramp-alignment flag fired, even if you cannot yet say whether the eventual cause will turn out to be ramp timing, a discount, or something else — the point is to track that it's unresolved *because of* period alignment, not because the cause is a mystery.
- **Discount not applied / applied incorrectly** — the invoiced amount matches the pre-discount (list) contracted value, or a different discount rate than the one stated on the opportunity.
- **Credit memo** — the variance is fully explained by a credit memo amount already captured in Net Invoiced Value; state the credit's stated reason if given.
- **Unbilled** — the contracted period has started (or is about to) but no invoice exists yet for it. This is informational, not necessarily an error — state it as such rather than listing it with the same urgency as a billing discrepancy, unless the period is already materially past its expected invoice date.
- **Duplicate / overbilled** — more than one invoice exists for the same account, Contract ID, and period, charging the identical contracted charge (same amount, same line item) more than once. (Per Step 2: identical-key, identical-amount duplicate billing records are always classified here, never reported as a match ambiguity.)
- **Unrecorded contract change** — the invoiced amount includes a line item (e.g., an "amendment," "true-up," or "expansion" charge) that does not correspond to anything in the Salesforce ramp schedule or any amendment record provided. This classification applies regardless of how many other invoices exist for the same Account/Contract ID/period (per Step 2) — an amendment-described line is never absorbed into a "Duplicate / overbilled" finding or reported as a match ambiguity just because it shares a key with another invoice. Do not assume this is a legitimate upsell or an overbilling error — flag it: `[NEEDS REVIEW: invoiced amount includes {line item/amount} with no corresponding Salesforce record for {Contract ID} — confirm whether a contract amendment or new order was executed and should be reflected in Salesforce]`.
- **Currency/FX** — the invoice is denominated in a different currency than the contracted value and no conversion rate was provided. Do not assume or apply a market FX rate yourself. Flag: `[NEEDS REVIEW: currency mismatch — {Contract ID} contracted in {CCY1}, invoiced in {CCY2}, no conversion rate provided; variance cannot be computed until a rate is supplied]`.
- **Unresolved** — all required data is present but the variance still doesn't fit any cause above with reasonable confidence. Flag: `[NEEDS REVIEW: variance of {amount} for {Contract ID}, period {X} — cause could not be determined from the data provided]`.

When a period's variance (or its very computability) is blocked by a data gap rather than merely hard to classify — missing field, unmatched or inferred-pending-confirmation join, currency mismatch with no rate, or ramp-alignment ambiguity — it still gets a cause row for Section III purposes (the matching category above), but its dollar amount is **not computable**, not zero. See the Section III instructions below for exactly how to tally and display this.

### Step 6 — Compile the reconciliation output

Use the Output Format below. Every opportunity/order from the Salesforce export appears somewhere in Section II, whether matched, unmatched, or inferred — none are dropped because their data was incomplete or their cause was ambiguous. Every row's Source column is populated per the citation rule in Auditability below; a row with no traceable source is flagged, not left blank.

---

## Output Format

```
OPPORTUNITY-TO-INVOICE RECONCILIATION — {PERIOD} — AI-ASSISTED DRAFT, REQUIRES REVOPS/SALES FINANCE REVIEW
=============================================================================================================
Reconciliation period:   [stated period, e.g. "November 2026 close"]
Join key used:           [stated key, e.g. "Account + Contract ID" — note if assumed rather than stated]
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
[The Source column is mandatory on every row — see the Source citation rule below. It is not optional formatting.]

────────────────────────────────────────────────────────────────
III. VARIANCE ATTRIBUTION SUMMARY
────────────────────────────────────────────────────────────────
| Cause | # of periods | Gross variance $ |
|---|---|---|
[One row per cause from Step 5 that has at least one period assigned to it, including "Unresolved / ramp-timing unclear" and "Unresolved" as separate rows when either has entries. Do not net positive and negative variances across different causes into a single "immaterial" line — show each cause's own total.

For any row whose periods include one or more that are flagged as unquantifiable (missing required field, unmatched or inferred-pending-confirmation join, ramp/invoice alignment unclear, or currency mismatch with no rate supplied): count those periods in "# of periods" same as any other period under that cause, but show "not computable" in "Gross variance $" for that row rather than $0 — a $0 figure would misstate a flagged, unresolved issue as having no dollar impact. If a cause row mixes quantifiable and unquantifiable periods, show both: e.g. "+$18,000 computed; N periods not computable."]

────────────────────────────────────────────────────────────────
IV. OPEN ITEMS FOR REVOPS / SALES FINANCE REVIEW
────────────────────────────────────────────────────────────────
[Every NEEDS REVIEW flag raised anywhere above — missing fields, unmatched records, inferred joins, period-alignment ambiguity, unrecorded contract changes, currency mismatches, and unresolved variances — consolidated in one list, each naming the specific Contract ID/Account/Invoice it concerns.]

This reconciliation is AI-assisted and does not constitute a revenue recognition
determination, a restatement of booked ARR, or confirmation that either system's
figures are correct. It identifies and attributes variances between contracted and
invoiced amounts for RevOps/Sales Finance to resolve; it does not decide which
system's number is right, and it does not recommend ASC 606 treatment.
```

---

## Auditability

- **Missing required fields**: flagged `[NEEDS REVIEW: {field} missing on {CRM/billing} record for {identifier} — cannot complete {step} without it]`, naming the specific record and the step blocked. Never substituted with an inferred or assumed value.
- **Unmatched records (either direction)**: flagged `[NEEDS REVIEW: unmatched — ...]` by name, never silently excluded from Section II or its totals.
- **Inferred joins**: flagged `[NEEDS REVIEW: inferred join — ...]` stating the specific basis for the inference (name similarity, amount proximity, etc.), and carried through all downstream sections still labeled "inferred," never promoted to "confirmed."
- **Ramp/invoice period misalignment**: flagged `[NEEDS REVIEW: ramp/invoice period alignment unclear — ...]` rather than the skill choosing its own proration or mapping rule.
- **Unrecorded contract changes**: flagged `[NEEDS REVIEW: invoiced amount includes {line} with no corresponding Salesforce record — ...]` rather than assumed to be a legitimate upsell or an overbilling error.
- **Currency mismatches**: flagged `[NEEDS REVIEW: currency mismatch — ...]` rather than converted using an assumed or looked-up FX rate.
- **Undetermined variance cause**: flagged `[NEEDS REVIEW: variance of {amount} ... cause could not be determined ...]` — the skill never forces a variance into the nearest-sounding cause category.
- **Source citation**: every contracted-value and invoiced-value figure in Section II is cited in that row's Source column, naming the specific export row/record it was drawn from (e.g., `[Source: SFDC Export, Row 14]`, `[Source: Billing Export, Invoice INV-30200]`). When a Contracted Period Value derives from a discount or ramp term that itself cites a contract clause or section number (e.g., "15% discount per contract Section 3.2"), the Source cell also names that clause (e.g., `[Source: SFDC Export, Row 2 — Contract Section 3.2]`) — do not drop the clause reference just because the row already has an export citation. A figure with no traceable source is flagged, not stated as fact.
- **Metric labeling**: every comparison in Section II is explicitly the Contracted Period Value vs. Net Invoiced Value for that period — TCV and ARR are reported for context only in the header, never silently substituted into the period-level comparison.
- **Consolidated Open Items list**: every flag raised anywhere in the reconciliation also appears in Section IV, so none are buried inside a single row of the Section II table.

---

## Constraints

- Do not force a match between a Salesforce record and a billing record absent a stated or exactly-agreeing join key. An inferred join is always labeled as such, never presented as confirmed.
- Do not fabricate a Contract ID, FX rate, proration split, or missing field value to complete a reconciliation row. A gap is flagged, never filled with a plausible-sounding placeholder.
- Do not net variances across different causes, periods, or opportunities to present a smaller-looking bottom-line number. Report gross variance by cause and by opportunity/period.
- Do not assert which system (Salesforce or billing) holds the "correct" figure. Report the variance and its probable cause; resolution is a RevOps/Sales Finance judgment.
- Do not blend TCV, ARR, and invoiced amounts without labeling which metric is being compared at each step.
- Do not render a revenue recognition conclusion or recommend ASC 606 treatment — this is a bookings-to-billings reconciliation, not an accounting determination.
- Do not silently drop an unmatched, partially-matched, or incomplete record from Section II or from the totals in Section I/III because its data was incomplete.
- Do not treat an "Unbilled" period as equivalent in urgency to a confirmed discrepancy unless the invoice is already materially overdue relative to the contracted period's start.
