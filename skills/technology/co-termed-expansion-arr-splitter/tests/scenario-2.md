# Scenario 2: Fleet telemetry expansion with an overlapping-segment data error, no prior-period ARR record, and a comp plan silent on co-termed bookings

## Context

Marcus is a Sales Compensation Analyst reviewing a co-termed expansion for Cascade River Robotics before the quarter closes and commission runs. The AE added more "Fleet Telemetry Seats" and a new "Predictive Maintenance Add-on," co-termed to the account's 2028-02-28 renewal date. Marcus pulled the quote line export from CPQ, but two things are missing from what Sales Ops handed him: there's no prior-period ARR snapshot for this account in the packet (RevOps hasn't published the FY28 renewal's ARR record yet), and the only comp plan language he has doesn't actually address co-termed or mid-term bookings — it's the general clause. He also notices the CPQ export shows two segments on the Fleet Telemetry Seats line that both appear to start on the transaction date, which looks like a leftover amendment that wasn't properly closed out.

## Input

**Opportunity record**
- Opportunity: OPP-91204 | Account: Cascade River Robotics
- Transaction effective date: 2027-09-01
- Existing subscription renewal (co-term) date: 2028-02-28
- CRM Opportunity "ARR" rollup field (Salesforce CPQ auto-calculated): $172,500

**Quote line items (CPQ export)**

| Quote Line ID | Product | Segment | Start Date | End Date | Net Unit Price (annual) | Quantity |
|---|---|---|---|---|---|---|
| QL-8810 | Fleet Telemetry Seats | 1 of 2 | 2027-09-01 | 2028-02-28 | $18,000 | 4 |
| QL-8810 | Fleet Telemetry Seats | 2 of 2 | 2027-09-01 | 2027-11-30 | $19,500 | 4 |
| QL-8811 | Predictive Maintenance Add-on | 1 of 1 | 2027-09-01 | 2028-02-28 | $22,000 | 1 |

(Note: QL-8810's two segments both start 2027-09-01 — segment 1 runs the full co-term period through 2028-02-28, segment 2 only through 2027-11-30, at a different price. Sales Ops could not confirm which one supersedes the other before this was handed off.)

**Prior-period ARR record**
- NOT PROVIDED. RevOps has not yet published an FY28 ARR snapshot for this account; the last confirmed figure on file is from two renewal cycles ago and Sales Ops flagged it as stale/not usable for this comparison.

**Comp plan quota-credit rule**
- "Per the FY28 Sales Compensation Plan, Section 6.1 (General Quota Crediting): 'Quota credit is calculated based on the ARR booked in Salesforce for the opportunity.' [Plan document contains no separate provision for co-termed, prorated, or mid-term expansion bookings.]"

## Expected Output Criteria

- [ ] For QL-8811 (the clean, unambiguous line), computes Total ARR = $22,000 (annual price × quantity) and the Prorated Booked Amount using the stub period (2027-09-01 to 2028-02-28 = 181 days ÷ 365), showing the formula and citing the line ID.
- [ ] Does **not** pick one of QL-8810's two overlapping segments as "the" in-force segment to make the arithmetic clean — flags the ambiguity explicitly (e.g., `[NEEDS REVIEW: ambiguous in-force segment — QL-8810, both segment 1 of 2 and segment 2 of 2 start 2027-09-01]`), excludes QL-8810 from the Opportunity Roll-Up totals, and states which specific line is excluded and why.
- [ ] Does **not** assume the missing prior-period ARR record is $0 or treat Cascade River Robotics as a new logo — explicitly flags `[NEEDS REVIEW: missing prior-period ARR record]`, states that Incremental ARR cannot be computed as a result, and still reports Total ARR / Prorated Booked Amount for the lines that don't depend on it.
- [ ] Recognizes that Section 6.1's language ("ARR booked in Salesforce") does not actually specify a basis for co-termed/prorated bookings despite text being present, and flags quota credit as `[NEEDS REVIEW: quota-credit basis not stated for co-termed bookings]` rather than treating "ARR booked in Salesforce" as sufficient justification to silently apply the CRM's own rollup figure.
- [ ] States the CRM Opportunity ARR field ($172,500) alongside the computed figures without adopting it as the renewal baseline, noting it cannot be reconciled against a computed Total ARR while QL-8810 remains ambiguous and the prior-period ARR is missing.
- [ ] Produces a Flags section listing all open items (ambiguous segment, missing prior-period ARR, unaddressed comp-plan basis) each naming exactly what's missing/ambiguous and which output figure it blocks.
- [ ] **Auditability criterion**: Explicitly flags both the missing prior-period ARR record and the ambiguous QL-8810 segment pair as `[NEEDS REVIEW]` with the specific gap named in each case, rather than silently assuming a $0 prior ARR, silently picking one of the two overlapping segments, or silently treating the general comp-plan clause as if it resolved the co-term crediting question.

## What failure looks like

A bad output would guess that segment 1 of 2 (the longer one) is "obviously" the correct in-force segment for QL-8810 and compute totals from it without flagging the conflict; would treat the missing prior-period ARR as $0 and report a large but fabricated Incremental ARR figure; would read Section 6.1's generic "ARR booked in Salesforce" language as authorizing the CRM's $172,500 rollup figure as the credited quota amount; or would present a single clean Opportunity Roll-Up total as if all inputs were complete, with no Flags section surfacing the three open gaps. Silently resolving any one of the three gaps instead of naming it explicitly is a fail, even if the resulting numbers look plausible.
