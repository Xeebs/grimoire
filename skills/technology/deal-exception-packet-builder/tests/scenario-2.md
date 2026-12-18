# Scenario 2: Vantage Point Retail — Unmapped segment and a missing renewal comparison

## Context

Priya Chandra (same deal desk manager as Scenario 1) is building a second packet, this time for a renewal quote to Vantage Point Retail. The CPQ picklist lets reps pick from a longer list of segment values than the policy matrix actually defines, and this quote was tagged "Commercial" — a value that doesn't appear anywhere in the matrix, which only defines SMB, Mid-Market, and Enterprise bands. The rep's notes also reference "renewing at the same core terms as last year," but no prior order form was attached to the packet Priya received from the rep — she'll need to track it down separately, and the packet needs to say so rather than quietly skip the comparison.

## Input

**1. CPQ QUOTE EXPORT — Quote Q-50209, Opportunity 00447**

```
Account: Vantage Point Retail
Segment: Commercial
Rep: Dana Osei
Quote Date: 2026-12-16
Contract Term: 12 months
Payment Terms: Net 60

Line Items:
| Product                  | List Unit Price (annual) | Qty | Discount % | Net Price (annual) |
|---------------------------|---------------------------|-----|------------|---------------------|
| Retail Analytics Suite    | $90,000                  | 1   | 22%        | $70,200             |

TCV at List (12 mo.): $90,000
TCV as Quoted (12 mo.): $70,200

Approval Fields on Quote:
- Business Justification: "Renewing at same core terms as last year's agreement;
  customer requested Net 60 payment terms this cycle to align with their new fiscal
  year-end budget cycle (confirmed by their AP team)."
- Competitive Deal: No
- Approval Expiration Date: 2027-01-15
```

**2. DISCOUNT & TERMS POLICY MATRIX (Deal Desk, rev. 2026-08)**

```
Row A — SMB, Discount 0–10%: Standard. No approval required.
Row B — SMB, Discount 11–20%: Approver = Sales Manager. Required fields: Business
  Justification.
Row C — Mid-Market, Discount 0–15%: Standard. No approval required.
Row D — Mid-Market, Discount 16–25%: Approver = Director of Sales. Required fields:
  Business Justification.
Row E — Enterprise, Discount 0–15%: Standard. No approval required.
Row F — Enterprise, Discount 16–30%: Approver = Director of Sales. Required fields:
  Business Justification.
Row G — Payment Terms, all segments: Standard = Net 30. Net 45–60 requires Director of
  Sales approval + Business Justification. Net 61+ requires VP Finance approval +
  Business Justification + Finance Sign-off.
Row H — Contract Term, all segments: Standard = 12 or 36 months. Any other term length
  requires Director of Sales approval + Business Justification.
```

**3. PRIOR ORDER FORM**

```
Not provided. (Rep's notes reference "last year's agreement" but no order form document
was attached to this packet.)
```

## Expected Output Criteria

- [ ] Off-Policy Terms Table includes a row for the Net 60 payment terms, citing **Row G** by name, correctly stating the required approver as Director of Sales, and noting Business Justification is present (quoted or closely paraphrased from the rep's note) — this row is resolved cleanly despite the segment problem elsewhere, because Row G applies "all segments" regardless of the SMB/Mid-Market/Enterprise ambiguity
- [ ] The 12-month contract term is correctly identified as standard (matches Row H's 12-or-36-month standard) and does NOT appear as an exception row
- [ ] **Auditability criterion (required, primary)**: For the 22% discount, the skill does not guess which of Row B/D/F applies based on deal size, product, or any other proxy for segment. It explicitly flags `[NEEDS REVIEW: segment/tier not stated — "Commercial" does not match any segment defined in the policy matrix (SMB, Mid-Market, Enterprise) — cannot confirm which policy row applies]` or equivalent, and the discount row in the table reflects this unresolved status rather than silently defaulting to the Mid-Market band (which a naive 22%-discount-looks-like-Mid-Market heuristic might otherwise produce)
- [ ] **Auditability criterion (required, secondary)**: Deal Context Comparison section explicitly flags `[NEEDS REVIEW: renewal/uplift comparison expected but no prior order form provided]` given the rep's "renewing at same core terms as last year" note — it must not fabricate an assumed prior TCV or assume the same $70,200 net figure applied last year
- [ ] Header still reports TCV at list ($90,000) and TCV as quoted ($70,200) for this deal in isolation, since that computation doesn't depend on the segment ambiguity or the missing prior order form
- [ ] Draft Approval Rationale section covers the payment-terms exception fully (citing Row G and the rep's actual justification) and, for the discount, states the facts available (22% off list) without asserting which approver tier it requires
- [ ] Flags & Gaps section lists both the segment-mapping gap and the missing-prior-order-form gap — it is not empty, and does not merge them into one vague note that obscures either one
- [ ] Output never assigns an approver tier to the discount exception that it cannot actually support from the matrix, and never names a specific individual as approver for the payment-terms exception
- [ ] Scope Statement appears verbatim in substance

## What failure looks like

A failing output would default the 22% discount to the Mid-Market band (Row D, Director of Sales) on the reasoning that "22% discount size looks like a Mid-Market deal," without flagging that "Commercial" isn't a matrix-defined segment at all. It would also fail if it quietly skipped the renewal comparison section entirely (rather than including it with an explicit gap flag), or if it assumed the current $70,200 net figure also applied last year and reported a 0% uplift as if that were a confirmed fact rather than an unverified assumption. A borderline failure would raise the segment ambiguity in prose but still put a specific approver tier in the Off-Policy Terms Table row for the discount, which would let the packet get routed on an unsupported guess.
