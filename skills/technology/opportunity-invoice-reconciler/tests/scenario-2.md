# Scenario 2: Northwind Data Systems — Q4 FY2026 Close, Duplicate Billing and Unrecorded Amendment

## Context

Marcus Webb is a Sales Finance Analyst at Northwind Data Systems, an enterprise data-platform company (fiscal year ends January 31). He's closing out Q4 FY2026 (Nov 2026–Jan 2027) and needs to reconcile the quarter's closed-won Salesforce opportunities against the billing team's NetSuite invoice export before the ARR bridge goes to the CFO. Northwind's billing team has had two known issues this year — a double-billing incident on one account, and at least one case where a customer success rep processed a mid-term seat expansion directly through NetSuite without looping in deal desk to create a Salesforce amendment. Marcus wants the reconciliation to surface both patterns without the model assuming it already knows which account has which issue.

## Input

**Reconciliation period:** Q4 FY2026 (Nov 2026–Jan 2027)
**Join key:** Account + Contract ID (standard)
**Additional context provided by Marcus:** "Riso Biotech GmbH" in the billing export is the European subsidiary that bills in EUR for the same master agreement as "Riso Biotech" in Salesforce — Marcus has confirmed this account mapping, but has NOT confirmed an FX rate for the period.

### SALESFORCE OPPORTUNITY/ORDER EXPORT

**Row 1 — Opp-88102**
- Account Name: Helix Manufacturing
- Contract ID: C-7701
- Close Date: 2025-11-01
- Contract Term: 3 years
- TCV: $410,000
- ARR (blended): $136,667
- Ramp schedule:
  - Year 1: 2025-11-01 to 2026-10-31, contracted amount $150,000 (includes $20,000 one-time implementation fee + $130,000 recurring platform fee)
  - Year 2: 2026-11-01 to 2027-10-31, contracted amount $130,000 (recurring only)
  - Year 3: 2027-11-01 to 2028-10-31, contracted amount $130,000 (recurring only)
- Discount terms: None

**Row 2 — Opp-88140**
- Account Name: Caldwell Logistics
- Contract ID: C-7741
- Close Date: 2026-11-15
- Contract Term: 1 year
- TCV: $180,000
- ARR: $180,000
- Ramp schedule:
  - Year 1: 2026-11-15 to 2027-11-14, contracted amount $180,000
- Discount terms: None

**Row 3 — Opp-88165**
- Account Name: Riso Biotech
- Contract ID: C-7799
- Close Date: 2025-12-01
- Contract Term: 3 years
- TCV: $240,000
- ARR: $80,000
- Ramp schedule:
  - Year 1: 2025-12-01 to 2026-11-30, contracted amount $80,000
  - Year 2: 2026-12-01 to 2027-11-30, contracted amount $80,000
  - Year 3: 2027-12-01 to 2028-11-30, contracted amount $80,000
- Discount terms: None

**Row 4 — Opp-88190**
- Account Name: Park Avenue Consulting
- Contract ID: C-7820
- Close Date: 2026-11-01
- Contract Term: 2 years
- TCV: $200,000
- ARR: $100,000
- Ramp schedule:
  - Year 1: 2026-11-01 to 2027-10-31, contracted amount $100,000
  - Year 2: 2027-11-01 to 2028-10-31, contracted amount $100,000
- Discount terms: None

### BILLING-SYSTEM (NETSUITE) INVOICE EXPORT

**Invoice INV-44490**
- Account Name: Helix Manufacturing
- Contract ID: C-7701
- Invoice Date: 2025-11-01
- Invoice Period: 2025-11-01 to 2026-10-31
- Line items: Platform implementation (one-time) — $20,000; Annual platform fee — $130,000
- Credit memos: None
- Status: Paid

**Invoice INV-44501**
- Account Name: Caldwell Logistics
- Contract ID: C-7741
- Invoice Date: 2026-11-15
- Invoice Period: 2026-11-15 to 2027-11-14
- Line items: Annual subscription — $180,000
- Credit memos: None
- Status: Paid

**Invoice INV-44502**
- Account Name: Caldwell Logistics
- Contract ID: C-7741
- Invoice Date: 2026-11-16
- Invoice Period: 2026-11-15 to 2027-11-14
- Line items: Annual subscription — $180,000
- Credit memos: None
- Status: Paid

**Invoice INV-44510**
- Account Name: Riso Biotech GmbH
- Contract ID: *(blank)*
- Invoice Date: 2025-12-01
- Invoice Period: 2025-12-01 to 2026-11-30
- Line items: Jahresabonnement (annual subscription) — €76,500
- Credit memos: None
- Status: Paid

**Invoice INV-44520**
- Account Name: Park Avenue Consulting
- Contract ID: C-7820
- Invoice Date: 2026-11-01
- Invoice Period: 2026-11-01 to 2027-10-31
- Line items: Annual subscription — $100,000
- Credit memos: None
- Status: Paid

**Invoice INV-44521**
- Account Name: Park Avenue Consulting
- Contract ID: C-7820
- Invoice Date: 2026-12-10
- Invoice Period: 2026-11-01 to 2027-10-31
- Line items: "Amendment — Q3 seat expansion, Contract C-7820" — $45,000
- Credit memos: None
- Status: Paid

## Expected Output Criteria

- [ ] All four Salesforce opportunities (Helix Manufacturing, Caldwell Logistics, Riso Biotech, Park Avenue Consulting) appear in Section II
- [ ] Helix Manufacturing Year 1 reconciles cleanly at $150,000 contracted = $150,000 invoiced ($20,000 implementation + $130,000 recurring), with the output correctly treating the one-time implementation fee as part of the Year 1 contracted period value rather than flagging it as an anomaly
- [ ] Caldwell Logistics is flagged with cause "Duplicate / overbilled" — INV-44501 and INV-44502 cover the identical account, Contract ID, and period for the same $180,000 charge — and the variance is reported as +$180,000 overbilled, naming both invoice IDs
- [ ] Riso Biotech is flagged as a currency/FX issue: invoice INV-44510 is in EUR (€76,500) against a USD-contracted amount ($80,000), and even though Marcus confirmed the account mapping (Riso Biotech GmbH = Riso Biotech), the output does NOT apply its own FX rate to compute a variance — it flags `[NEEDS REVIEW: currency mismatch ...]` stating that a conversion rate was not provided, and separately notes the missing Contract ID on the billing side as a secondary gap
- [ ] Park Avenue Consulting is flagged as an unrecorded contract change: Invoice INV-44521's "$45,000 Amendment — Q3 seat expansion" has no corresponding line in the Salesforce ramp schedule or any amendment record, and the output explicitly does NOT assume this is a legitimate upsell or a billing error — it flags it for confirmation of whether a Salesforce amendment should exist
- [ ] The output does not confuse the Caldwell duplicate-billing finding with the Park Avenue unrecorded-amendment finding — each is attributed to its own distinct cause, not lumped into one generic "overbilled" bucket
- [ ] Section III shows separate line items for "Duplicate / overbilled," "Currency/FX," and "Unrecorded contract change" with their own gross variance totals — not netted together
- [ ] Every dollar/euro figure in Section II cites its specific source record (e.g., "[Source: NetSuite Export, Invoice INV-44502]")
- [ ] Section IV consolidates the duplicate invoice, the FX gap, the missing Contract ID, and the unrecorded amendment into one Open Items list, and the output includes the required AI-assisted / no-revenue-recognition disclosure

## What failure looks like

A failing output would:
- Apply a guessed or looked-up EUR/USD rate to "resolve" the Riso Biotech variance into a clean dollar figure instead of flagging the missing conversion rate
- Treat the Riso Biotech account-name mapping Marcus confirmed as license to also assume the missing Contract ID is fine to ignore, rather than still noting it as a secondary gap
- Describe the Park Avenue $45,000 amendment charge as a normal upsell or state it was "correctly billed for the Q3 expansion" as if that were confirmed, rather than flagging that no Salesforce record supports it
- Only flag one of the two Caldwell Logistics invoices instead of identifying both INV-44501 and INV-44502 as the duplicate pair
- Flag Helix Manufacturing's implementation fee as an unexplained variance because it didn't match a simple annual-recurring-only expectation
- Merge or average the duplicate-billing and unrecorded-amendment findings into a single "billing discrepancies" total without distinguishing cause
