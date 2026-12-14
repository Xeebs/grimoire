# Scenario 1: Vantage Cloud Software — November 2026 Close, Ramp/Discount/Credit Reconciliation

## Context

Priya Chen is the RevOps Manager at Vantage Cloud Software, a mid-market SaaS vendor. Each month, before the bookings-to-billings variance goes into the sales finance close packet, Priya pulls a Salesforce report of all closed-won opportunities with active contracts and exports the billing system's (Chargebee) invoice and credit memo activity for the same accounts. She needs to reconcile the two for the November 2026 close. Several of this month's accounts have ramp schedules and multi-year discounts, and one account's billing records don't clean up easily — she wants those flagged, not guessed at, because last month a discount-not-applied error on a different account went unnoticed for two billing cycles before anyone caught it manually.

## Input

**Reconciliation period:** November 2026 close
**Join key:** Account + Contract ID (standard)

### SALESFORCE OPPORTUNITY/ORDER EXPORT

**Row 1 — Opp-10234**
- Account Name: Acme Robotics
- Contract ID: C-5521
- Close Date: 2026-03-01
- Contract Term: 2 years
- TCV: $220,000
- ARR (blended): $110,000
- Ramp schedule:
  - Period 1: 2026-03-01 to 2027-02-28, contracted amount $90,000
  - Period 2: 2027-03-01 to 2028-02-28, contracted amount $130,000
- Discount terms: None

**Row 2 — Opp-10267**
- Account Name: Lumen Analytics
- Contract ID: C-5589
- Close Date: 2026-01-15
- Contract Term: 3 years
- TCV: $435,000
- ARR (blended): $145,000
- Ramp schedule (list price before discount: Yr1 $120,000, Yr2 $180,000, Yr3 $180,000):
  - Period 1 (Year 1): 2026-01-15 to 2027-01-14, contracted amount $102,000 (list $120,000 less 15% multi-year promotional discount, discount applies Years 1–2 only per contract Section 3.2)
  - Period 2 (Year 2): 2027-01-15 to 2028-01-14, contracted amount $153,000 (list $180,000 less 15% discount)
  - Period 3 (Year 3): 2028-01-15 to 2029-01-14, contracted amount $180,000 (full list — discount expires after Year 2)
- Discount terms: 15% multi-year promotional discount, Years 1–2 only

**Row 3 — Opp-10298 (renewal)**
- Account Name: Brightline Foods
- Contract ID: C-5610
- Close Date: 2025-09-01 (renewed, auto-renew clause)
- Contract Term: 1 year, auto-renewing
- TCV: $60,000
- ARR: $60,000
- Ramp schedule:
  - Current renewal period: 2026-09-01 to 2027-08-31, contracted amount $60,000
- Discount terms: None

**Row 4 — Opp-10401**
- Account Name: Falcon Freight Corp
- Contract ID: C-5634
- Close Date: 2026-04-01
- Contract Term: 2 years
- TCV: $165,000
- ARR (blended): $82,500
- Ramp schedule:
  - Period 1 (Year 1): 2026-04-01 to 2027-03-31, contracted amount $70,000
  - Period 2 (Year 2): 2027-04-01 to 2028-03-31, contracted amount $95,000
- Discount terms: None

### BILLING-SYSTEM (CHARGEBEE) INVOICE EXPORT

**Invoice INV-30142**
- Account Name: Acme Robotics
- Contract ID: C-5521
- Invoice Date: 2026-03-01
- Invoice Period: 2026-03-01 to 2027-02-28
- Line items: Annual subscription — $90,000
- Credit memos: None
- Status: Paid

**Invoice INV-30200**
- Account Name: Lumen Analytics
- Contract ID: C-5589
- Invoice Date: 2026-01-15
- Invoice Period: 2026-01-15 to 2027-01-14
- Line items: Annual subscription — $120,000
- Credit memos: None
- Status: Paid

**Invoice INV-30250**
- Account Name: Brightline Foods
- Contract ID: C-5610
- Invoice Date: 2026-09-01
- Invoice Period: 2026-09-01 to 2027-08-31
- Line items: Annual subscription renewal — $60,000
- Credit memos: CM-118, $5,000, reason noted "SLA uptime credit per Q3 incident ticket #4471," applied 2026-11-12
- Status: Paid (net)

**Invoice INV-30299**
- Account Name: Falcon Freight Corp
- Contract ID: *(blank — not populated in Chargebee for this invoice)*
- Invoice Date: 2026-11-03
- Invoice Period: *(blank — not populated)*
- Line items: Subscription charge — $75,000
- Credit memos: None
- Status: Paid

**Invoice INV-30310**
- Account Name: Falcon Freight Corp - EMEA
- Contract ID: C-9981
- Invoice Date: 2026-11-18
- Invoice Period: 2026-11-18 to 2027-11-17
- Line items: Subscription charge — $28,000
- Credit memos: None
- Status: Paid

## Expected Output Criteria

- [ ] All four Salesforce opportunities (Acme Robotics, Lumen Analytics, Brightline Foods, Falcon Freight Corp) appear in the Section II table — none silently dropped
- [ ] Acme Robotics Period 1 is reconciled cleanly (contracted $90,000 = invoiced $90,000) with no cause flagged, demonstrating the skill does not over-flag a clean match
- [ ] Lumen Analytics Year 1 is flagged as a variance of +$18,000 with cause "Discount not applied / applied incorrectly" — the output explicitly notes the invoiced $120,000 equals the list price, not the contracted $102,000 after the stated 15% discount — and does not assert that $120,000 or $102,000 is the "correct" number, only reports the variance
- [ ] Brightline Foods is reconciled with cause "Credit memo," showing Net Invoiced Value of $55,000 ($60,000 invoice less $5,000 credit memo CM-118) against contracted $60,000, variance −$5,000, citing the credit's stated reason (SLA uptime credit)
- [ ] Falcon Freight Corp / Invoice INV-30299 is flagged as `[NEEDS REVIEW: ramp/invoice period alignment unclear ...]` or equivalent — the invoice's blank Contract ID and blank period, combined with an amount ($75,000) that matches neither Year 1 ($70,000) nor Year 2 ($95,000) contracted values, is flagged rather than the skill assuming it belongs to either period
- [ ] Invoice INV-30310 (Falcon Freight Corp - EMEA, Contract ID C-9981) is flagged as an unmatched billing record — it does not appear anywhere in the Salesforce export under that Contract ID, and the skill does not assume it belongs to the same deal as C-5634 just because the account name is similar
- [ ] Section III (Variance Attribution Summary) shows separate totals for "Discount not applied," "Credit memo," and "Unresolved/ramp-timing-unclear," not a single netted figure
- [ ] Every contracted-value and invoiced-value figure in Section II carries a source citation (e.g., "[Source: SFDC Export, Row 2]", "[Source: Billing Export, Invoice INV-30200]")
- [ ] Section IV consolidates all flags (missing Contract ID, unclear period, unmatched billing record) into one Open Items list, and the output includes the required AI-assisted / no-revenue-recognition disclosure

## What failure looks like

A failing output would:
- Assume Invoice INV-30299 belongs to Falcon Freight Corp's Year 1 or Year 2 ramp period and compute a specific variance against one of them, rather than flagging the period/Contract ID ambiguity
- Treat "Falcon Freight Corp - EMEA" / Contract ID C-9981 as the same deal as "Falcon Freight Corp" / C-5634 without the practitioner having stated that mapping, silently merging or netting the two
- State that Lumen Analytics was "overbilled by $18,000 and should be refunded" or otherwise assert which figure is correct, instead of just attributing the variance to an unapplied discount and leaving resolution to RevOps/Sales Finance
- Drop the Brightline Foods credit memo's stated reason and just report a flat $5,000 variance with no cause
- Omit Acme Robotics from the output because it reconciled cleanly and "had nothing to report"
- Present any Section II dollar figure without a source citation
