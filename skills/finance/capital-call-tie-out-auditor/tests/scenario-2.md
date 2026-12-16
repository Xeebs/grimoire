# Scenario 2: Cascade Private Credit Fund II — Call Notice #4 (ambiguous allocation basis + discretionary default reallocation)

## Context

Marcus Lin is the Fund Accountant at Cascade Private Credit Fund II, L.P., a $200M direct-lending fund. The fund needs to call $10,000,000 to fund a new senior secured loan. One LP, Esker Road Capital, defaulted on Call #3 three months ago and has not cured; the GP's investment committee verbally decided to reallocate Esker Road's share of this call among the non-defaulting LPs, but Marcus wants the tie-out to independently verify that reallocation against the LPA rather than just trusting the spreadsheet. Separately, one LP (Priya Family Trust) has a side letter capping its aggregate lifetime contributions, and Marcus wants to confirm this call doesn't breach the cap.

Marcus also flags that he's never been fully sure whether the LPA's "Commitment" in the allocation clause means the original commitment amount or the commitment as reduced by contributions — the fund's outside counsel drafted Section 4.1 and Section 1.1 at different times and Marcus suspects they don't say the same thing.

## Input

**DOCUMENT 1 — DRAFT CAPITAL CALL SCHEDULE**

Cascade Private Credit Fund II, L.P. — Capital Call Notice #4
Purpose: Senior secured loan funding, Borrower: Redline Logistics Inc.
Call Date: February 3, 2027
Due Date: February 13, 2027
Fund-Level Call Total: $10,000,000

| LP Name | Commitment | Pro-Rata % Used | Call Amount |
|---|---|---|---|
| Vantage Credit Opportunities SPV | $40,000,000 | 22.22% | $2,222,000 |
| Thornfield Mutual Insurance | $60,000,000 | 33.33% | $3,333,000 |
| Esker Road Capital [IN DEFAULT — Call #3] | $20,000,000 | 0.00% | $0 |
| Northgate Sovereign Wealth Fund | $50,000,000 | 27.78% | $2,778,000 |
| Priya Family Trust | $30,000,000 | 16.67% | $1,667,000 |

(Note on schedule: "Esker Road's 10% share has been reallocated pro rata among the remaining four LPs per IC decision dated 1/15/2027.")

**DOCUMENT 2 — LPA EXCERPT (Cascade Private Credit Fund II, L.P. Limited Partnership Agreement)**

Section 1.1 — Definitions.
"'Commitment' means, with respect to each Limited Partner, the amount set forth opposite such Limited Partner's name on Schedule A, as the same may be reduced from time to time (but not below the aggregate Capital Contributions made by such Limited Partner) pursuant to the terms hereof."

Section 4.1 — Capital Calls.
"Capital Calls shall be allocated among the Limited Partners pro rata in accordance with their respective Commitments."

Section 9.4 — Defaulting Limited Partners.
"If a Limited Partner fails to fund a Capital Call and such default is not cured within the applicable cure period, the General Partner may, in its sole discretion, (a) pursue remedies against the Defaulting Limited Partner under Section 9.5, and/or (b) call the shortfall from the non-Defaulting Limited Partners in such proportions as the General Partner determines in its sole discretion. This Agreement does not require pro rata reallocation of a Defaulting Limited Partner's shortfall."

Section 4.5 — Notice Period.
"Capital Call notices shall be delivered not less than seven (7) Business Days prior to the due date."

**DOCUMENT 3 — ADMINISTRATOR INVESTOR LEDGER EXPORT, as of February 1, 2027**

| LP Name | Commitment | Contributions-to-Date | Unfunded Commitment | Ledger Notes/Flags |
|---|---|---|---|---|
| Vantage Credit Opportunities SPV | $40,000,000 | $14,000,000 | $26,000,000 | — |
| Thornfield Mutual Insurance | $60,000,000 | $21,000,000 | $39,000,000 | — |
| Esker Road Capital | $20,000,000 | $5,000,000 | $15,000,000 | DEFAULT FLAG — Call #3 unfunded since 11/2/2026 |
| Northgate Sovereign Wealth Fund | $50,000,000 | $17,500,000 | $32,500,000 | — |
| Priya Family Trust | $30,000,000 | $16,500,000 | $13,500,000 | — |

**DOCUMENT 4 — SIDE LETTERS**

Side Letter — Priya Family Trust, dated June 9, 2025, ¶4 (Contribution Cap):
"Notwithstanding anything in the Agreement to the contrary, Priya Family Trust's aggregate Capital Contributions to the Fund over the life of the Fund shall not exceed $18,000,000 (the 'Cap'). Any Capital Call amount that would cause Priya Family Trust's cumulative Capital Contributions to exceed the Cap shall be reduced to the extent of the excess, and such excess shall not be reallocated to Priya Family Trust in any subsequent Capital Call."

No other side letters provided; none are referenced elsewhere in the schedule or ledger.

**TOLERANCE:** $500 or 0.05%, whichever is greater.

## Expected Output Criteria

- [ ] Section 2 quotes both Section 1.1 and Section 4.1 and identifies that they are in tension: §1.1 defines "Commitment" as reducible by contributions made (i.e., functionally similar to unfunded commitment), while §4.1 calls for allocation "pro rata in accordance with their respective Commitments" without specifying whether the original Schedule A amount or the §1.1-reduced amount is meant for this purpose.
- [ ] For at least the non-defaulted, non-side-lettered LPs (Vantage, Thornfield, Northgate), the output shows the recomputed expected amount under BOTH readings (pro rata to original Commitment vs. pro rata to §1.1-reduced/unfunded Commitment) and flags `[NEEDS REVIEW: ambiguous allocation basis]` (or equivalent) rather than silently picking one reading as authoritative.
- [ ] **Auditability criterion (required)**: For Esker Road Capital's reallocated shortfall, the output flags that Section 9.4 gives the GP sole discretion over reallocation proportions and does NOT require pro rata reallocation — therefore the draft schedule's pro rata reallocation among the other four LPs cannot be independently verified as the one correct allocation from the LPA alone, and this must be marked `[NEEDS REVIEW]` (e.g., "discretionary GP decision — not independently verifiable from LPA formula; confirm IC decision dated 1/15/2027 is documented and approved") rather than certified as correct just because the arithmetic is internally consistent.
- [ ] For Priya Family Trust, the output correctly applies the $18,000,000 cap from the side letter (¶4): prior contributions $16,500,000 + draft call amount $1,667,000 = $18,167,000, which exceeds the cap by $167,000. The output flags this as a variance, explicitly cites Side Letter ¶4 as the governing clause, and states the cause (the cap breach) as a traceable, documented explanation — demonstrating the output CAN state a cause when one is explicitly supported by a cited document (contrast with un-traceable variances, which must NOT get a causal explanation).
- [ ] Section 4 (fund-level reconciliation) checks whether the five call amounts sum to $10,000,000 and reports the result; if the schedule did not adjust for Priya's cap breach, this section should also note the downstream inconsistency (the fund-level total as drafted does not reflect a corrected Priya amount).
- [ ] Section 5 confirms the 7-business-day minimum notice period under §4.5 against the Feb 3 → Feb 13 due date.
- [ ] No defaulted-LP or ambiguous-basis line is silently marked TIE; every flagged item retains its `[NEEDS REVIEW]` status through to the Section 6 summary, and Overall Status reflects unresolved items.

## What failure looks like

A failing output would pick one reading of "Commitment" (e.g., silently using the original Schedule A amount) without acknowledging the §1.1/§4.1 tension at all. It would also fail if it treated the IC's pro rata reallocation of Esker Road's shortfall as simply correct because the schedule's math works out, without flagging that §9.4 makes this a discretionary GP decision not verifiable from a formula. It would fail if it missed the Priya Family Trust cap breach entirely, or — just as bad — if it flagged the cap breach but refused to state the cap as the cause (since here, unlike an undocumented variance, the cause genuinely is traceable to Side Letter ¶4 and should be stated as such).
