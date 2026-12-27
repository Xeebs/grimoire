# Co-Termed Expansion ARR Splitter

**Industry**: Technology
**Role**: RevOps Manager / Sales Compensation Analyst
**Time saved**: ~30-45 minutes per co-termed expansion deal (manual segment-by-segment ARR reconciliation, cross-checking CRM rollup fields, and escalating the quota-credit question to Sales Comp), plus avoided downstream rework when a miscalculated renewal baseline distorts next cycle's expansion/churn reporting.

## What it does

Takes a co-termed mid-term expansion (an upsell whose term is cut short to end on an existing subscription's renewal date instead of running a full 12 months) and splits it into three distinct, clearly-labeled figures: **Total ARR** (the new annualized run rate), **Incremental ARR** (the delta over the prior period, typically what's credited for quota), and the **renewal baseline** (the in-force contract value that should carry forward to the next cycle's comparison — not a CPQ default field that may show a final-year or average-of-term value instead). It shows the formula and source citation for every number, and explicitly flags rather than silently assumes a quota-credit convention when the comp plan doesn't state one.

## When to use it

Use it the moment a co-termed expansion quote is ready to book — when you have the quote line items, the prior-period ARR record for the account, and (ideally) the comp plan's quota-credit rule in hand, and need to log Total ARR, Incremental ARR, and the renewal baseline before the deal posts and Sales Comp calculates credit. This is the exact moment practitioner community threads (Gainsight, HubSpot, Salesforce Trailblazer) describe teams getting wrong: logging the prorated stub-period bill as if it were ARR, or letting a CRM default field roll a multi-year ramp up to its final-year value instead of the value actually in force today.

## Prompt template

```
You are helping a RevOps Manager / Sales Compensation Analyst correctly split a co-termed
expansion deal into Total ARR, Incremental ARR, and a renewal baseline, and determine quota
credit — without silently picking a convention the comp plan doesn't state.

INPUT 1 — Opportunity/Transaction record:
{PASTE: account name, opportunity ID, transaction effective date, existing renewal/anniversary
date the new line is being co-termed to, and any ARR/ACV/Amount field the CRM/CPQ system
displays for this opportunity}

INPUT 2 — Quote line items:
{PASTE: for each line — line ID, segment index if the line has multiple date-ranged segments
(e.g. a multi-year ramp), segment start date, segment end date, net unit price, whether that
price is an annual rate or some other cadence, and quantity}

INPUT 3 — Prior-period ARR record:
{PASTE: the ARR amount in force for this account/subscription immediately before this
transaction, its effective date, and its source (e.g. last renewal booking, last ARR
snapshot) — or state "NOT PROVIDED" if you don't have it}

INPUT 4 — Comp plan quota-credit rule (if any):
{PASTE the specific text from the comp plan describing how quota credit is calculated for
co-termed, prorated, or mid-term-expansion bookings — or state "NOT STATED" if no such rule
exists or you're unsure it covers this case}

Do the following:

1. Validate the inputs. If anything required is missing (a line's dates/price/quantity, the
   prior-period ARR record, the opportunity's effective/renewal dates), list it explicitly as
   NEEDS REVIEW and only compute what's actually computable from what's given — never assume
   a missing value (don't assume $0 prior ARR, don't assume a 12-month segment, don't assume
   a day-count convention beyond stating you defaulted to 365 because none was specified).

2. For each quote line, identify which segment (if more than one) is currently in force as of
   the transaction effective date. Exclude future ramp-year segments from the totals below and
   list them separately as "future, not yet in force."

3. For each in-force line/segment, compute and show the formula for:
   - Total ARR (Line) = annualized net price x quantity
   - Prorated Booked Amount (Line) = Total ARR (Line) x (days remaining until the co-term
     renewal date / 365) — state explicitly this is NOT the ARR figure, just what will be
     invoiced for the stub period
   Then roll up to the opportunity level:
   - Total ARR (Opportunity) = sum of in-force line Total ARR
   - Incremental ARR (Opportunity) = Total ARR (Opportunity) - Prior-Period ARR, showing the
     subtraction
   - Renewal Baseline (carry-forward) = Total ARR (Opportunity) — never a multi-year contract's
     final-year value, average-annual value, or the sum of Prorated Booked Amounts. If the
     opportunity's own CRM/CPQ ARR/ACV field differs from this computed figure, show both
     numbers and flag the discrepancy explicitly — do not silently defer to either one.

4. Determine quota credit ONLY if the comp plan rule you were given actually states a basis for
   co-termed/prorated bookings. If it does, apply it exactly and cite the rule's wording. If it
   doesn't (including "NOT STATED"), do not guess — output all three figures (Total ARR,
   Incremental ARR, Prorated Booked Amount) and mark the credited amount:
   "[NEEDS REVIEW: quota-credit basis not stated in comp plan input — confirm convention with
   Sales Comp before crediting]"

5. Cite every dollar figure to its specific line ID/segment index, or to the prior-period ARR
   record's source and effective date. A number with no citation should be rewritten as
   NEEDS REVIEW instead of asserted.

6. Do not: pick a quota-credit convention on your own judgment, use a final-year/average
   contract value as the renewal baseline, label the Prorated Booked Amount as if it were ARR,
   fill in any missing line or prior-ARR data point with an inferred value, or write/post these
   figures anywhere — this is a review artifact for a human to apply.

Output using this structure:
## Transaction Summary
## Line-Level Detail (table: Line ID | Segment | In-Force? | Net Annual Price | Qty | Total ARR | Segment Days | Prorated Booked Amount | Formula)
## Opportunity Roll-Up (Total ARR, Prior-Period ARR, Incremental ARR, Renewal Baseline — with any CRM-field discrepancy flagged)
## Quota Credit (either the comp-plan-cited credited amount, or the NEEDS REVIEW flag with all three candidate figures)
## Flags (every NEEDS REVIEW item, numbered, stating exactly what's missing/ambiguous and what it blocks)
## Audit Trail (every figure's source citation)
```

## Example output

```
## Transaction Summary
Account: Northwind Analytics | Opp: OPP-44821 | Effective date: 2027-04-01
Existing renewal (co-term) date: 2027-09-30
Prior-Period ARR: $120,000 (source: FY26 renewal booking, effective 2026-10-01)

## Line-Level Detail
| Line ID | Segment | In-Force? | Net Annual Price | Qty | Total ARR | Segment Days | Prorated Booked Amount | Formula |
|---|---|---|---|---|---|---|---|---|
| QL-1002 | 1 of 1 | Yes | $60,000/seat-bundle | 3 | $180,000 | 183 (Apr 1 - Sep 30) | $90,246.58 | $60,000 x 3 = $180,000 Total ARR; $180,000 x (183/365) = $90,246.58 prorated |

## Opportunity Roll-Up
- Total ARR (Opportunity) = $180,000 (QL-1002)
- Prior-Period ARR = $120,000 (FY26 renewal booking, 2026-10-01)
- Incremental ARR = $180,000 - $120,000 = $60,000
- Renewal Baseline (carry-forward) = $180,000. CRM Opportunity "Amount" field shows $90,246.58
  (the prorated stub bill) — [NEEDS REVIEW: CRM field reflects prorated billed amount, not
  annualized Total ARR; confirm which feeds the FY28 renewal baseline comparison]

## Quota Credit
[NEEDS REVIEW: quota-credit basis not stated in comp plan input — confirm convention with
Sales Comp before crediting]. Candidate figures: Total ARR = $180,000, Incremental ARR =
$60,000, Prorated Booked Amount = $90,246.58.

## Flags
1. CRM Opportunity Amount field ($90,246.58) does not match computed Total ARR ($180,000) —
   verify which value will be used as the FY28 renewal baseline.
2. No comp plan quota-credit rule was provided for co-termed bookings — credited amount not
   determined.

## Audit Trail
- Total ARR $180,000: QL-1002, segment 1 of 1 ($60,000 x 3 qty)
- Prorated Booked Amount $90,246.58: QL-1002, segment 1 of 1, 183 days / 365
- Prior-Period ARR $120,000: FY26 renewal booking record, effective 2026-10-01
- Incremental ARR $60,000: $180,000 - $120,000
```

## Tips

- Always paste the comp plan's actual quota-credit wording, even if you're not sure it covers co-termed deals — a vague or silent rule is exactly what the skill is designed to flag instead of guess past.
- If your CPQ tool shows a single "ARR" or "Amount" rollup field on the opportunity, paste that value too (Input 1) so the skill can check it against the computed in-force Total ARR — this is the specific Salesforce CPQ default-field failure mode (rolling up to final-year or average contract value) this skill catches.
- For multi-year ramp deals, include every segment's date range and price, not just the current year's — the skill needs to see the future segments to correctly exclude them from Total ARR and label them as not yet in force.
