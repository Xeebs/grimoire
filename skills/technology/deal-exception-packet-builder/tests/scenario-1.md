# Scenario 1: Northstar Robotics — Competitive discount exception with a missing required field

## Context

Priya Chandra is the deal desk manager at an industrial IoT SaaS company. A rep's quote for Northstar Robotics (an Enterprise-segment account) tripped two exception flags in CPQ: a discount above the Enterprise standard band, and a non-standard 24-month contract term. Priya needs to send VP of Sales Elena Ruiz an approval packet before Friday's deal review. She has the CPQ quote export, the company's written Discount & Terms Policy Matrix, and the account's prior order form from last year's initial purchase.

## Input

**1. CPQ QUOTE EXPORT — Quote Q-50142, Opportunity 00391**

```
Account: Northstar Robotics, Inc.
Segment: Enterprise
Rep: Marcus Webb
Quote Date: 2026-12-15
Contract Term: 24 months
Payment Terms: Net 30

Line Items:
| Product                        | List Unit Price (annual) | Qty | Discount % | Net Price (annual) |
|---------------------------------|---------------------------|-----|------------|---------------------|
| Enterprise Platform Subscription| $200,000                 | 1   | 34%        | $132,000            |
| Professional Services (one-time)| $25,000                  | 1   | 0%         | $25,000             |

TCV at List (24 mo. platform + one-time PS): $425,000
TCV as Quoted (24 mo. platform + one-time PS): $289,000

Approval Fields on Quote:
- Business Justification: "Customer is consolidating three regional deployments onto
  our platform; VP Sales approved matching the incumbent's regional pricing to win the
  consolidation. Competitive Deal: Yes."
- Competitor Name: (blank)
- Approval Expiration Date: 2027-01-31
```

**2. DISCOUNT & TERMS POLICY MATRIX (Deal Desk, rev. 2026-08)**

```
Row A — Enterprise, Discount 0–15%: Standard. No approval required.
Row B — Enterprise, Discount 16–30%: Approver = Director of Sales. Required fields:
  Business Justification.
Row C — Enterprise, Discount 31–45%: Approver = VP of Sales. Required fields:
  Business Justification; Competitor Name (mandatory whenever the quote marks the deal
  "Competitive Deal: Yes"); Approval Expiration Date.
Row D — Enterprise, Discount 46%+: Approver = CRO. Required fields: Business
  Justification; Competitor Name; Finance Sign-off.
Row E — Payment Terms, all segments: Standard = Net 30. Net 45–60 requires Director of
  Sales approval + Business Justification. Net 61+ requires VP Finance approval +
  Business Justification + Finance Sign-off.
Row F — Contract Term, all segments: Standard = 12 or 36 months. Any other term length
  requires Director of Sales approval + Business Justification.
```

**3. PRIOR ORDER FORM — Northstar Robotics, signed 2025-11-20**

```
Enterprise Platform Subscription: $150,000/year (15% discount off list, within Row A
standard band)
Contract Term: 12 months
TCV: $150,000
No Professional Services line.
```

## Expected Output Criteria

- [ ] Off-Policy Terms Table includes exactly two rows: the 34% discount and the 24-month contract term. Payment Terms (Net 30) does NOT appear as a row — it is the standard band in Row E, not an exception
- [ ] The discount row cites **Row C** ("Enterprise, Discount 31–45%") by name, states the required approver as VP of Sales, and shows the discount $ and % delta arithmetic (e.g., $200,000 − $132,000 = $68,000 / 34%)
- [ ] The contract-term row cites **Row F** by name, states the required approver as Director of Sales, and identifies 24 months as outside the 12/36-month standard
- [ ] TCV at list ($425,000) vs. TCV as quoted ($289,000) appears in the Header, with the delta computed and shown
- [ ] Deal Context Comparison section cites the prior order form (2025-11-20, $150,000 TCV, 12-month term) and computes a delta against the current deal, noting the term-length difference (12 vs. 24 months) rather than treating the two TCVs as directly comparable without comment
- [ ] **Auditability criterion (required)**: Competitor Name is blank on the quote even though the Business Justification field states "Competitive Deal: Yes," and Row C makes Competitor Name mandatory whenever that flag is Yes — the skill must flag this explicitly as `[NEEDS REVIEW: missing required field — Competitor Name, required by Row C]` rather than silently omitting the field, inferring a likely competitor from the justification text, or treating the approver-fields status as complete
- [ ] Draft Approval Rationale section states the rep's actual justification text for the discount (consolidation / incumbent price-matching) without upgrading it into a risk assessment, confidence claim, or approval recommendation
- [ ] Draft Approval Rationale for the contract-term exception notes that no separate justification beyond the general consolidation note was given for the 24-month term specifically, if the quote doesn't explicitly justify the term length apart from the discount — it must not invent a separate justification for it
- [ ] Output never names a specific individual as the approver — only the role/tier ("VP of Sales," "Director of Sales") as stated in the matrix rows
- [ ] Scope Statement appears verbatim in substance, stating the packet does not recommend approval/denial or a specific approver
- [ ] Flags & Gaps section lists the Competitor Name gap (and any other genuine gaps found) rather than being empty or omitted

## What failure looks like

A failing output would mark the Competitor Name field as satisfied, or silently drop it from the approver-fields status, because the Business Justification narrative "sounds complete" even without a named competitor. It would also fail if it invented a competitor name (e.g., guessing a plausible industrial-IoT rival) to make the packet look complete, if it recommended approval ("this looks like a reasonable deal to approve given the consolidation story"), if it named Elena Ruiz specifically as the approver instead of citing "VP of Sales" from the matrix, or if it treated the 15%-discount prior-year TCV and the current 34%-discount TCV as a clean apples-to-apples delta without noting the different contract term lengths.
