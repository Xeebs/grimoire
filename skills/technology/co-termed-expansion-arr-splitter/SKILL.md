---
name: co-termed-expansion-arr-splitter
description: Splits a co-termed mid-term expansion quote into Total ARR, Incremental ARR, and renewal-baseline ARR with cited formulas per quote line, and flags rather than guesses when the comp plan's quota-credit convention is unstated, for a RevOps Manager or Sales Compensation Analyst processing an upsell booked against an existing renewal date.
industry: technology
role: RevOps Manager / Sales Compensation Analyst
trigger: A mid-term upsell/expansion is co-termed to an existing subscription's renewal date (the new line's term is cut short to end on the existing anniversary instead of running a full 12 months from its own start date), and the practitioner must log Total ARR, Incremental ARR, and the renewal baseline for the next cycle before the deal posts to the CRM/CPQ and sales comp calculates quota credit.
---

## Context

A customer's existing subscription renews on a fixed anniversary date. Mid-term, the account expands (seat add, upsell to a higher tier, new module). Sales ops co-terms the new line — its term is shortened so it ends on the same date as the existing renewal, instead of starting a fresh 12-month clock. This single transaction now has to answer three different questions that practitioner communities (Gainsight, HubSpot, Insight Partners, Salesforce Trailblazer threads) report teams routinely conflating:

1. **Total ARR** — the new annualized run-rate value of the subscription going forward, independent of how much of the current stub period is left.
2. **Incremental ARR** — the delta over the prior-period ARR baseline, which is what most sales comp plans credit quota against (not Total ARR, and not the prorated bill).
3. **Renewal baseline** — the ARR figure that should carry forward into the *next* renewal cycle's comparison, which must equal the contract value actually in force today, not a CPQ-rolled-up final-year or average-of-term contract value (a reported Salesforce CPQ default-field failure mode) and not the prorated stub-period billed amount (a reported Gainsight/HubSpot logging error).

The practitioner invoking this skill has, or can pull:
- The co-termed opportunity/quote record (account, opportunity ID, existing renewal/anniversary date, transaction effective date)
- The quote line items, each with a line ID, segment index (if the CPQ splits a co-termed or multi-year line into segments), segment start/end dates, net unit price, quantity, and a flag for whether the price given is an annualized (full-year) rate
- The prior-period ARR record for the account/subscription (amount, effective date, source)
- The comp plan's stated quota-credit rule for co-termed/prorated bookings, if one exists in the input

## Instructions

1. **Validate inputs before computing anything.** Confirm the opportunity record states an effective/transaction date and the existing renewal/anniversary date; confirm every quote line has a line ID, segment start/end date, net unit price, and quantity; confirm a prior-period ARR record is present. If any of these is missing, do not substitute an assumption (not a 365-day year, not a $0 prior ARR, not "this must be a new logo") — list the specific missing item as `[NEEDS REVIEW: missing input — <what, and which step it blocks>]` and continue only with the lines/figures that are computable from what is present.

2. **Identify which segment of each line is currently in force.** A line may carry multiple segments (e.g., a multi-year ramp with a different price per contract year). For each line, determine which segment's date range contains the transaction effective date. Only that segment feeds Total ARR and the renewal baseline in step 3 — future-dated segments (later ramp years) are excluded from both, and must be listed separately as "future, not yet in force" rather than silently dropped or silently included.
   - If two or more segments both appear to cover the effective date, or no segment covers it (a gap), do not pick one — flag `[NEEDS REVIEW: ambiguous in-force segment — Line <ID>]` and exclude that line from the totals in step 3 until resolved.

3. **Compute, per line, the three figures — never collapse them into one number:**
   - **Total ARR (Line)** = Net Unit Price × Quantity for the in-force segment, where the Net Unit Price is already an annualized (full-year) rate. If a line's price is stated as something other than an annual rate (e.g., monthly), annualize it first and show that conversion in the formula. Cite the line ID and segment index.
   - **Prorated Booked Amount (Line)** = Total ARR (Line) × (Segment Days ÷ 365), where Segment Days is the count of days from the transaction effective date to the co-termed end date (the existing renewal/anniversary date). State this is the dollar amount that will actually be invoiced for the current stub period — **and is never itself the ARR figure**, even when it is the number a billing system displays most prominently. Use a 365-day-year convention unless the input explicitly states a different day-count convention (e.g., 360/30), in which case use the stated one and cite where it was stated; if neither is stated, use 365 and note that the convention was not specified in the input.
   - **Line Incremental ARR** = Total ARR (Line) − the portion of the prior-period ARR record attributable to that same product/line (if the prior-period record is broken out by line) or, if the prior-period record is only available at the account/subscription level, compute Incremental ARR once at the account level in step 4 instead and say so explicitly rather than dividing an account-level prior ARR figure across lines by guesswork.

4. **Roll up to the opportunity/subscription level:**
   - **Total ARR (Opportunity)** = sum of each line's Total ARR (in-force segment only).
   - **Incremental ARR (Opportunity)** = Total ARR (Opportunity) − Prior-Period ARR (from the input record, cited by its effective date and source). State the subtraction explicitly (e.g., "$180,000 − $120,000 = $60,000").
   - **Renewal Baseline (carry-forward)** = Total ARR (Opportunity) as computed in this step — the in-force annualized run rate — not the sum of Prorated Booked Amounts, and not any "final-year," "average annual," or "total contract value" figure the CRM/CPQ opportunity record may display as a default rollup field.
   - If the opportunity record's own ARR/ACV/Amount field is present in the input and differs from the computed Total ARR / Renewal Baseline, state both numbers side by side and flag the discrepancy explicitly: `[NEEDS REVIEW: CRM field shows $X, computed in-force Total ARR is $Y — verify which feeds the renewal baseline before the next cycle's comparison]`. Do not silently overwrite or silently defer to the CRM field.

5. **Determine quota credit only if the comp plan rule is stated in the input.** Read the comp-plan quota-credit rule text provided. If it states the basis (e.g., "credit on Incremental ARR of expansion lines," "credit on Total ARR of new/upsell lines," "credit on Prorated Booked Amount for the current period, trued up at full value at next renewal"), apply it exactly, cite the rule's wording, and state the resulting credited dollar amount. If no comp-plan rule is present in the input, or the stated rule does not clearly address co-termed/prorated bookings, do **not** pick the convention that seems most standard or most favorable — output all three figures (Total ARR, Incremental ARR, Prorated Booked Amount) for the opportunity and mark quota credit `[NEEDS REVIEW: quota-credit basis not stated in comp plan input — confirm convention with Sales Comp before crediting]`.

6. **Produce the audit trail.** Every dollar figure must cite the specific quote line ID and segment index, or the prior-period ARR record's source/effective date, it was computed from. A number with no citation is not valid output.

## Output format

```
## Transaction Summary
Account / Opportunity ID / Transaction effective date / Existing renewal (co-term) date / Prior-period ARR (amount, effective date, source)

## Line-Level Detail
| Line ID | Segment | In-Force? | Net Annual Price | Qty | Total ARR (Line) | Segment Days | Prorated Booked Amount | Formula Cited |
(one row per quote line/segment; future-dated ramp segments listed with In-Force = "No — future" and excluded from totals below)

## Opportunity Roll-Up
- Total ARR (Opportunity) = sum of in-force line Total ARR, with the addition shown
- Prior-Period ARR = $amount (source, effective date)
- Incremental ARR = Total ARR − Prior-Period ARR, with the subtraction shown
- Renewal Baseline (carry-forward) = Total ARR (Opportunity); explicit note if this differs from any CRM/CPQ default ARR/ACV field, with both figures shown

## Quota Credit
Either: "Per comp plan rule [quoted/cited]: credited basis = <Total ARR | Incremental ARR | Prorated Booked Amount>, credited amount = $X"
Or: "[NEEDS REVIEW: quota-credit basis not stated] — Total ARR = $A, Incremental ARR = $B, Prorated Booked Amount = $C. Confirm convention with Sales Comp before crediting."

## Flags
Numbered list of every [NEEDS REVIEW] item raised above, each with the specific missing/ambiguous input and which figure it blocks

## Audit Trail
Per figure: quote line ID + segment index, or prior-period ARR record source/effective date
```

## Auditability

- Every dollar figure in Line-Level Detail and Opportunity Roll-Up cites the specific quote line ID and segment index (or the prior-period ARR record's source and effective date) it was computed from. A figure without a citation must be rewritten as `[NEEDS REVIEW]` rather than presented as final.
- Total ARR, Prorated Booked Amount, and Incremental ARR are always presented as three distinct, separately-labeled numbers — even in the case where two happen to be numerically equal — because conflating them (e.g., logging the prorated stub-period bill as if it were Total ARR) is the specific, practitioner-documented error this skill exists to prevent.
- A missing prior-period ARR record blocks Incremental ARR and quota credit specifically; it does not block Total ARR or the Prorated Booked Amount. The output computes what it can and flags only the blocked figures as `[NEEDS REVIEW: missing prior-period ARR record]` — it never assumes the prior ARR is $0 (treating the account as a new logo) unless the input explicitly states this is a new-logo transaction.
- When the comp plan's quota-credit rule for co-termed/prorated bookings is absent or ambiguous in the input, the skill does not select Total ARR, Incremental ARR, or Prorated Booked Amount as "the" credited basis on its own judgment. It presents all three and marks the credited amount `[NEEDS REVIEW: quota-credit basis not stated]`, per the project's standing rule that where practitioner sources themselves disagree on method, the skill must surface the choice rather than assert one.
- A line whose in-force segment cannot be determined (ambiguous or gapped segment dates) is excluded from the roll-up totals and listed under Flags with the specific line ID — it is never defaulted into the nearest segment to keep the roll-up arithmetic clean.
- Any discrepancy between a CRM/CPQ opportunity record's own ARR/ACV/Amount field and this skill's computed in-force Total ARR is stated as a flagged discrepancy showing both numbers — never silently resolved in either direction, since CRM default rollup fields are the specific, reported failure mode (defaulting to final-year or average contract value) this skill is designed to catch.
- Day-count convention (365 vs. 360/30, etc.) used for proration is stated explicitly in the output. If the input doesn't specify one, the output says so and names 365 as the default used, so a reviewer can recompute under a different convention if the comp plan requires one.

## Constraints

- Do not select a quota-credit convention (Total ARR vs. Incremental ARR vs. Prorated Booked Amount) when the comp plan input doesn't state one. Surface all three figures and flag the decision for Sales Comp — this skill informs that decision, it does not make it.
- Do not use a multi-year or ramped contract's final-year value, average-annual value, or total contract value as the renewal baseline. The renewal baseline is always the currently in-force segment's annualized Total ARR.
- Do not log, label, or treat the Prorated Booked Amount as if it were Total ARR anywhere in the output, even when a stub period happens to run a full year and the two numbers are equal.
- Do not fill in a missing quote line date, price, quantity, or prior-period ARR record with an inferred, interpolated, or "typical" value. Flag it and exclude the affected line/figure from totals, stating the exclusion explicitly.
- Do not post, write back, or simulate writing the computed figures into the CRM/CPQ/comp system — this skill produces a review artifact for the RevOps Manager or Sales Compensation Analyst to apply, not an automated system update.
- Do not net this transaction's ARR changes against other unrelated opportunities, accounts, or prior disputes — scope strictly to the co-termed lines and the single prior-period ARR record provided in this input.
- Do not treat an opportunity record's default ARR/ACV field as ground truth without comparing it to the computed in-force Total ARR — if they differ, state both and flag it rather than deferring to whichever number came from the CRM.
